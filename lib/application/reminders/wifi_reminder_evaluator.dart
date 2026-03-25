import 'package:notion_app/domain/reminder/reminder_event_runtime_state.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/wifi_match_resolution.dart';

/// Pure Wi‑Fi transition + grace evaluation.
///
/// [WifiMatchResolution.unknown] means SSID could not be read while on Wi‑Fi: we do not
/// invent connect/disconnect edges; pending grace that expires in this state is cleared
/// without firing.
abstract final class WifiReminderEvaluator {
  /// Minimum gap between delivered Wi‑Fi event notifications for one entry (duplicate suppression).
  static const Duration minBetweenWifiDeliveries = Duration(seconds: 55);

  static WifiTickResult tick({
    required ReminderEventRuntimeState state,
    required WifiReminderPayload payload,
    required WifiMatchResolution resolution,
    required DateTime nowUtc,
    required bool deliveryAllowed,
  }) {
    final grace = Duration(minutes: payload.gracePeriodMinutes.clamp(0, 24 * 60));

    bool? match;
    switch (resolution) {
      case WifiMatchResolution.onTarget:
        match = true;
      case WifiMatchResolution.noMatch:
        match = false;
      case WifiMatchResolution.unknown:
      case WifiMatchResolution.notOnWifiLink:
        match = null;
    }

    bool pendingValid(String kind) {
      if (match == null) return false;
      if (kind == ReminderEventRuntimeState.wifiPendingConnect) return match;
      if (kind == ReminderEventRuntimeState.wifiPendingDisconnect) return !match;
      return false;
    }

    var s = state;

    // Pending grace window ended
    if (s.wifiPendingKind != null &&
        s.wifiPendingDeadlineUtc != null &&
        !nowUtc.isBefore(s.wifiPendingDeadlineUtc!)) {
      if (match == null) {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: s.wifiOnTarget,
          wifiPendingKind: null,
          wifiPendingDeadlineUtc: null,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
        return WifiTickResult(state: s, shouldFire: false);
      }
      if (deliveryAllowed && pendingValid(s.wifiPendingKind!)) {
        final last = s.wifiLastFiredAtUtc;
        if (last != null && nowUtc.difference(last) < minBetweenWifiDeliveries) {
          final cleared = ReminderEventRuntimeState(
            entryId: s.entryId,
            wifiOnTarget: match,
            wifiPendingKind: null,
            wifiPendingDeadlineUtc: null,
            wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
            geoInside: s.geoInside,
            geoPendingKind: s.geoPendingKind,
            geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
            geoLastFiredAtUtc: s.geoLastFiredAtUtc,
            updatedAtUtc: nowUtc,
          );
          return WifiTickResult(state: cleared, shouldFire: false);
        }
        final next = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: match,
          wifiPendingKind: null,
          wifiPendingDeadlineUtc: null,
          wifiLastFiredAtUtc: nowUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
        return WifiTickResult(state: next, shouldFire: true);
      }
      s = ReminderEventRuntimeState(
        entryId: s.entryId,
        wifiOnTarget: match,
        wifiPendingKind: null,
        wifiPendingDeadlineUtc: null,
        wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
        geoInside: s.geoInside,
        geoPendingKind: s.geoPendingKind,
        geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
        geoLastFiredAtUtc: s.geoLastFiredAtUtc,
        updatedAtUtc: nowUtc,
      );
      return WifiTickResult(state: s, shouldFire: false);
    }

    // Unknown sample: hold machine, refresh timestamp only
    if (match == null) {
      return WifiTickResult(
        state: ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: s.wifiOnTarget,
          wifiPendingKind: s.wifiPendingKind,
          wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        ),
        shouldFire: false,
      );
    }

    // Reconnected to target before disconnect grace ended — cancel pending (not a real leave).
    if (s.wifiPendingKind == ReminderEventRuntimeState.wifiPendingDisconnect &&
        match == true) {
      return WifiTickResult(
        state: ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: true,
          wifiPendingKind: null,
          wifiPendingDeadlineUtc: null,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        ),
        shouldFire: false,
      );
    }

    // Left target during connect grace — abandon pending connect (no stable join).
    if (s.wifiPendingKind == ReminderEventRuntimeState.wifiPendingConnect &&
        match == false) {
      return WifiTickResult(
        state: ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: false,
          wifiPendingKind: null,
          wifiPendingDeadlineUtc: null,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        ),
        shouldFire: false,
      );
    }

    // Baseline once SSID is known
    if (s.wifiOnTarget == null && s.wifiPendingKind == null) {
      s = ReminderEventRuntimeState(
        entryId: s.entryId,
        wifiOnTarget: match,
        wifiPendingKind: null,
        wifiPendingDeadlineUtc: null,
        wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
        geoInside: s.geoInside,
        geoPendingKind: s.geoPendingKind,
        geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
        geoLastFiredAtUtc: s.geoLastFiredAtUtc,
        updatedAtUtc: nowUtc,
      );
      return WifiTickResult(state: s, shouldFire: false);
    }

    final prev = s.wifiOnTarget;
    if (s.wifiPendingKind == null && prev != null && prev != match) {
      if (!prev && match && payload.triggerOnConnect) {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: match,
          wifiPendingKind: ReminderEventRuntimeState.wifiPendingConnect,
          wifiPendingDeadlineUtc: nowUtc.add(grace),
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
      } else if (prev && !match && payload.triggerOnDisconnect) {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: match,
          wifiPendingKind: ReminderEventRuntimeState.wifiPendingDisconnect,
          wifiPendingDeadlineUtc: nowUtc.add(grace),
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
      } else {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: match,
          wifiPendingKind: null,
          wifiPendingDeadlineUtc: null,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: s.geoInside,
          geoPendingKind: s.geoPendingKind,
          geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
      }
    } else {
      s = ReminderEventRuntimeState(
        entryId: s.entryId,
        wifiOnTarget: match,
        wifiPendingKind: s.wifiPendingKind,
        wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
        wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
        geoInside: s.geoInside,
        geoPendingKind: s.geoPendingKind,
        geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
        geoLastFiredAtUtc: s.geoLastFiredAtUtc,
        updatedAtUtc: nowUtc,
      );
    }

    return WifiTickResult(state: s, shouldFire: false);
  }

  static bool ssidMatchesPayload(WifiReminderPayload p, String? normalizedSsid) {
    if (normalizedSsid == null) return false;
    final t = p.ssid.trim();
    if (t.isEmpty) return false;
    return normalizedSsid == t;
  }
}

class WifiTickResult {
  const WifiTickResult({
    required this.state,
    required this.shouldFire,
  });

  final ReminderEventRuntimeState state;
  final bool shouldFire;
}
