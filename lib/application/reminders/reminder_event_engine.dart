import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:notion_app/application/reminders/event_reminder_capability_snapshot.dart';
import 'package:notion_app/application/reminders/geofence_reminder_evaluator.dart';
import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/application/reminders/native_geofence/native_geofence_monitor_port.dart';
import 'package:notion_app/application/reminders/native_geofence/native_geofence_registration.dart';
import 'package:notion_app/application/reminders/reminder_event_background_port.dart';
import 'package:notion_app/application/reminders/reminder_event_debug_log.dart';
import 'package:notion_app/application/reminders/reminder_event_delivery.dart';
import 'package:notion_app/application/reminders/reminder_event_diagnostics.dart';
import 'package:notion_app/application/reminders/wifi_reminder_evaluator.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/reminder/reminder_engine_metadata.dart';
import 'package:notion_app/domain/reminder/reminder_event_runtime_state.dart';
import 'package:notion_app/domain/reminder/reminder_monitoring_semantics.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/reminder_scheduling_candidate.dart';
import 'package:notion_app/domain/reminder/wifi_match_resolution.dart';
import 'package:notion_app/domain/repositories/journal_repository.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_source.dart';

/// Foreground event engine: Wi‑Fi + geolocation proximity (foundation for background handoff).
///
/// Product rules:
/// - Only [JournalRepository.listReminderSchedulingCandidates] rows (material, incomplete).
/// - Dismissed notifications do not complete tasks; new transitions can fire again.
/// - Snooze blocks delivery until expired (state machine still advances).
///
/// **Reliability:** [recoverAfterForeground] runs orphan cleanup, monitor restarts, and a
/// full environment sample after cold start / resume. Concurrent [processWifiSnapshot] /
/// [processLocationSnapshot] calls are serialized to avoid duplicate deliveries.
class ReminderEventEngine {
  ReminderEventEngine({
    required JournalRepository repository,
    required LocalNotificationGateway gateway,
    required CurrentWifiNetworkSource wifiSource,
    Connectivity? connectivity,
    NativeGeofenceMonitorPort? nativeGeofenceMonitor,
    ReminderEventBackgroundPort? backgroundPort,
  })  : _repository = repository,
        _gateway = gateway,
        _wifiSource = wifiSource,
        _connectivity = connectivity ?? Connectivity(),
        _nativeGeofenceMonitor =
            nativeGeofenceMonitor ?? const NoOpNativeGeofenceMonitor(),
        _backgroundPort =
            backgroundPort ?? const NoOpReminderEventBackgroundPort();

  final JournalRepository _repository;
  final LocalNotificationGateway _gateway;
  final CurrentWifiNetworkSource _wifiSource;
  final Connectivity _connectivity;
  final NativeGeofenceMonitorPort _nativeGeofenceMonitor;
  final ReminderEventBackgroundPort _backgroundPort;

  StreamSubscription<List<ConnectivityResult>>? _connSub;
  Timer? _wifiPoll;
  StreamSubscription<Position>? _posSub;
  bool _started = false;

  bool _wifiBusy = false;
  bool _geoBusy = false;

  /// Two consecutive “off target” samples required before treating as a real disconnect edge
  /// (reduces false triggers from one-off SSID misreads while still on the network).
  final Map<String, int> _wifiOffTargetStreak = {};

  bool get isStarted => _started;

  Future<void> startForeground() async {
    if (_started) return;
    _started = true;
    await _gateway.requestPermissionsIfNeeded();
    await _restartWifiMonitors();
    await _restartGeoMonitors();
    reminderEventDebugLog('foreground started');
  }

  Future<void> stop() async {
    _started = false;
    await _connSub?.cancel();
    _connSub = null;
    _wifiPoll?.cancel();
    _wifiPoll = null;
    await _posSub?.cancel();
    _posSub = null;
    reminderEventDebugLog('stopped');
  }

  /// Rule changes, editor save, orchestrator resync — lightweight path (same as recovery).
  Future<void> resyncActiveEventReminders() async {
    await recoverAfterForeground(
      reason: 'resync',
      pausedDuration: null,
    );
  }

  /// Full consistency pass after startup or resume: orphans, monitors, fresh samples.
  Future<void> recoverAfterForeground({
    required String reason,
    Duration? pausedDuration,
  }) async {
    if (!_started) return;
    await reconcileRuntimeStatesWithActiveRules();
    await _restartWifiMonitors();
    await _restartGeoMonitors();
    reminderEventDebugLog(
      'recover reason=$reason paused=${pausedDuration?.inSeconds ?? 0}s',
    );
    await reevaluateCurrentEnvironment();
    await _applyRecoveryMetadata(reason, pausedDuration);
    await _syncNativeGeofences();
    await _backgroundPort.onForegroundRecoveryCompleted(
      reason: reason,
      pausedDuration: pausedDuration,
    );
    await _backgroundPort.syncNativeMonitoringFromActiveRules();
  }

  Future<void> _applyRecoveryMetadata(
    String reason,
    Duration? pausedDuration,
  ) async {
    final meta = await _repository.getReminderEngineMetadata();
    final now = DateTime.now().toUtc();
    var gap = meta.monitoringGapDetected;
    String? gapNote = meta.monitoringGapNoteRu;
    if (pausedDuration != null) {
      if (pausedDuration >=
          ReminderMonitoringSemantics.monitoringGapHeuristicThreshold) {
        gap = true;
        gapNote = ReminderMonitoringSemantics.monitoringGapNoteRu;
      } else if (pausedDuration < const Duration(minutes: 5)) {
        gap = false;
        gapNote = null;
      }
    }
    await _repository.upsertReminderEngineMetadata(
      ReminderEngineMetadata(
        id: meta.id,
        lastAndroidBootRescheduleUtc: meta.lastAndroidBootRescheduleUtc,
        lastForegroundRecoveryUtc: now,
        monitoringGapDetected: gap,
        monitoringGapNoteRu: gapNote,
        nativeGeofenceSlotsRegistered: meta.nativeGeofenceSlotsRegistered,
        lastLifecycleRecoveryReason: reason,
      ),
    );
  }

  Future<void> _syncNativeGeofences() async {
    final candidates = await _repository.listReminderSchedulingCandidates();
    final desired = <NativeGeofenceRegistration>{};
    for (final c in candidates) {
      if (c.payload.ruleKind != ReminderRuleKind.geofence) continue;
      final p = c.payload as GeofenceReminderPayload;
      desired.add(NativeGeofenceRegistration.fromPayload(c.entryId, p));
    }
    final r = await _nativeGeofenceMonitor.syncMonitoredRegions(desired);
    final meta = await _repository.getReminderEngineMetadata();
    await _repository.upsertReminderEngineMetadata(
      meta.copyWith(
        nativeGeofenceSlotsRegistered: r.registeredCount,
      ),
    );
  }

  /// Drop stale runtime rows (entry deleted / reminder removed / completed).
  Future<void> reconcileRuntimeStatesWithActiveRules() async {
    final candidates = await _repository.listReminderSchedulingCandidates();
    final ids = candidates.map((c) => c.entryId).toSet();
    await _repository.deleteOrphanReminderEventRuntimeStates(ids);
  }

  Future<void> reevaluateCurrentEnvironment() async {
    await processWifiSnapshot();
    await processLocationSnapshot(await _tryPosition());
  }

  Future<EventReminderCapabilitySnapshot> readCapabilitySnapshot() async {
    return EventReminderCapabilitySnapshot.capture();
  }

  Future<ReminderEventDiagnostics> collectDiagnostics({
    required String reason,
    Duration? pausedDuration,
  }) async {
    final cap = await readCapabilitySnapshot();
    final wifi = await _readWifiObservation();
    final pos = await _tryPosition();
    final wifiLine = 'wifi link=${wifi.onWifi} ssid=${wifi.ssid ?? "(null)"} '
        'resolution=${wifi.resolutionHint}';
    final locLine = pos == null
        ? 'location: null'
        : 'location: ${pos.latitude.toStringAsFixed(5)},${pos.longitude.toStringAsFixed(5)}';

    final candidates = await _repository.listReminderSchedulingCandidates();
    final lines = <String>[];
    for (final c in candidates) {
      if (c.payload.ruleKind == ReminderRuleKind.dateTime) continue;
      final st = await _repository.getReminderEventRuntimeState(c.entryId);
      lines.add('${c.entryId} ${c.payload.ruleKind}: $st');
    }

    final meta = await _repository.getReminderEngineMetadata();

    return ReminderEventDiagnostics(
      reason: reason,
      pausedDuration: pausedDuration,
      capability: cap,
      wifiObservationLine: wifiLine,
      locationLine: locLine,
      runtimeLines: lines,
      engineMetadata: meta,
      platformLabel: defaultTargetPlatform.name,
    );
  }

  Future<void> processWifiSnapshot() async {
    if (!_gateway.isInitialized || _wifiBusy) return;
    _wifiBusy = true;
    try {
      final results = await _connectivity.checkConnectivity();
      final onWifi = results.contains(ConnectivityResult.wifi);
      final snap = await _wifiSource.read();
      final now = DateTime.now().toUtc();
      final candidates = await _repository.listReminderSchedulingCandidates();
      final wifiIds = <String>{
        for (final c in candidates)
          if (c.payload.ruleKind == ReminderRuleKind.wifi) c.entryId,
      };
      _wifiOffTargetStreak.removeWhere((id, _) => !wifiIds.contains(id));

      for (final c in candidates) {
        if (c.payload.ruleKind != ReminderRuleKind.wifi) continue;
        final p = c.payload as WifiReminderPayload;
        final existing = await _repository.getReminderEventRuntimeState(c.entryId);
        final prevOnTarget = existing?.wifiOnTarget;
        var resolution = _wifiResolution(
          onWifi: onWifi,
          payload: p,
          snapSsid: snap.ssid,
        );
        if (p.triggerOnDisconnect &&
            prevOnTarget == true &&
            resolution == WifiMatchResolution.noMatch) {
          final streak = (_wifiOffTargetStreak[c.entryId] ?? 0) + 1;
          _wifiOffTargetStreak[c.entryId] = streak;
          if (streak < 2) {
            resolution = WifiMatchResolution.unknown;
          }
        } else if (resolution == WifiMatchResolution.onTarget ||
            resolution == WifiMatchResolution.notOnWifiLink) {
          _wifiOffTargetStreak.remove(c.entryId);
        }
        await _runWifiCandidate(c, p, resolution, now);
      }
    } finally {
      _wifiBusy = false;
    }
  }

  Future<void> processLocationSnapshot(Position? position) async {
    if (!_gateway.isInitialized || position == null || _geoBusy) return;
    _geoBusy = true;
    try {
      final now = DateTime.now().toUtc();
      final candidates = await _repository.listReminderSchedulingCandidates();
      for (final c in candidates) {
        if (c.payload.ruleKind != ReminderRuleKind.geofence) continue;
        final p = c.payload as GeofenceReminderPayload;
        final existing = await _repository.getReminderEventRuntimeState(c.entryId);
        final dist = GeofenceReminderEvaluator.distanceMeters(
          p,
          position.latitude,
          position.longitude,
        );
        final inside = GeofenceReminderEvaluator.classifyInside(
          distanceMeters: dist,
          radiusMeters: p.radiusMeters,
          previousInside: existing?.geoInside,
        );
        await _runGeoCandidate(c, p, inside, now);
      }
    } finally {
      _geoBusy = false;
    }
  }

  WifiMatchResolution _wifiResolution({
    required bool onWifi,
    required WifiReminderPayload payload,
    required String? snapSsid,
  }) {
    // Cellular / offline Wi‑Fi radio: do **not** map to [noMatch] — that looked like
    // “left target SSID” and caused false disconnect triggers.
    if (!onWifi) return WifiMatchResolution.notOnWifiLink;
    final trimmed = snapSsid?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return WifiMatchResolution.unknown;
    }
    return WifiReminderEvaluator.ssidMatchesPayload(payload, trimmed)
        ? WifiMatchResolution.onTarget
        : WifiMatchResolution.noMatch;
  }

  Future<void> _runWifiCandidate(
    ReminderSchedulingCandidate c,
    WifiReminderPayload p,
    WifiMatchResolution resolution,
    DateTime nowUtc,
  ) async {
    final existing = await _repository.getReminderEventRuntimeState(c.entryId);
    final base = existing ?? ReminderEventRuntimeState.initial(c.entryId, nowUtc);
    final snooze = await _repository.getActiveReminderSnooze(c.entryId);
    final deliveryAllowed =
        snooze == null || !snooze.untilUtc.isAfter(DateTime.now().toUtc());
    final r = WifiReminderEvaluator.tick(
      state: base,
      payload: p,
      resolution: resolution,
      nowUtc: nowUtc,
      deliveryAllowed: deliveryAllowed,
    );
    await _repository.upsertReminderEventRuntimeState(r.state);
    if (r.shouldFire && deliveryAllowed) {
      await ReminderEventDelivery.deliver(
        gateway: _gateway,
        candidate: c,
        eventTag: 'Wi‑Fi',
      );
      reminderEventDebugLog('deliver wifi entry=${c.entryId}');
    }
  }

  Future<void> _runGeoCandidate(
    ReminderSchedulingCandidate c,
    GeofenceReminderPayload p,
    bool inside,
    DateTime nowUtc,
  ) async {
    final existing = await _repository.getReminderEventRuntimeState(c.entryId);
    final base = existing ?? ReminderEventRuntimeState.initial(c.entryId, nowUtc);
    final snooze = await _repository.getActiveReminderSnooze(c.entryId);
    final deliveryAllowed =
        snooze == null || !snooze.untilUtc.isAfter(DateTime.now().toUtc());
    final r = GeofenceReminderEvaluator.tick(
      state: base,
      payload: p,
      inside: inside,
      nowUtc: nowUtc,
      deliveryAllowed: deliveryAllowed,
    );
    await _repository.upsertReminderEventRuntimeState(r.state);
    if (r.shouldFire && deliveryAllowed) {
      await ReminderEventDelivery.deliver(
        gateway: _gateway,
        candidate: c,
        eventTag: 'Место',
      );
      reminderEventDebugLog('deliver geofence entry=${c.entryId}');
    }
  }

  Future<void> _restartWifiMonitors() async {
    await _connSub?.cancel();
    _connSub = null;
    _wifiPoll?.cancel();
    _wifiPoll = null;
    final hasWifi = await _hasWifiRule();
    if (!hasWifi) {
      reminderEventDebugLog('wifi monitors: no rules');
      return;
    }
    _connSub = _connectivity.onConnectivityChanged.listen((_) {
      unawaited(processWifiSnapshot());
    });
    _wifiPoll = Timer.periodic(const Duration(seconds: 14), (_) {
      unawaited(processWifiSnapshot());
    });
  }

  Future<void> _restartGeoMonitors() async {
    await _posSub?.cancel();
    _posSub = null;
    final hasGeo = await _hasGeoRule();
    if (!hasGeo) {
      reminderEventDebugLog('geo monitors: no rules');
      return;
    }
    final perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    if (await Geolocator.checkPermission() == LocationPermission.deniedForever) {
      reminderEventDebugLog('geo: location denied');
      return;
    }
    final service = await Geolocator.isLocationServiceEnabled();
    if (!service) {
      reminderEventDebugLog('geo: location service off');
      return;
    }
    _posSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        distanceFilter: 35,
      ),
    ).listen(
      (pos) {
        unawaited(processLocationSnapshot(pos));
      },
      onError: (Object e) {
        reminderEventDebugLog('geo stream error: $e');
      },
    );
  }

  Future<bool> _hasWifiRule() async {
    final all = await _repository.listReminderSchedulingCandidates();
    return all.any((c) => c.payload.ruleKind == ReminderRuleKind.wifi);
  }

  Future<bool> _hasGeoRule() async {
    final all = await _repository.listReminderSchedulingCandidates();
    return all.any((c) => c.payload.ruleKind == ReminderRuleKind.geofence);
  }

  Future<Position?> _tryPosition() async {
    try {
      return await Geolocator.getLastKnownPosition() ??
          await Geolocator.getCurrentPosition();
    } catch (_) {
      return null;
    }
  }

  Future<_WifiObservation> _readWifiObservation() async {
    final results = await _connectivity.checkConnectivity();
    final onWifi = results.contains(ConnectivityResult.wifi);
    final snap = await _wifiSource.read();
    final resolution = snap.ssid == null && onWifi
        ? 'unknown'
        : (onWifi ? 'resolved' : 'no_wifi');
    return _WifiObservation(
      onWifi: onWifi,
      ssid: snap.ssid,
      resolutionHint: resolution,
    );
  }

  /// Debug: last known rows (best-effort).
  Future<String> debugDumpRuntimeSummary() async {
    final candidates = await _repository.listReminderSchedulingCandidates();
    final buf = StringBuffer('event candidates=${candidates.length}\n');
    for (final c in candidates) {
      if (c.payload.ruleKind == ReminderRuleKind.dateTime) continue;
      final st = await _repository.getReminderEventRuntimeState(c.entryId);
      buf.writeln('${c.entryId} ${c.payload.ruleKind}: $st');
    }
    return buf.toString();
  }
}

class _WifiObservation {
  const _WifiObservation({
    required this.onWifi,
    required this.ssid,
    required this.resolutionHint,
  });

  final bool onWifi;
  final String? ssid;
  final String resolutionHint;
}
