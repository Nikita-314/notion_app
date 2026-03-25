import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/reminders/reminder_event_engine.dart';
import 'package:notion_app/application/reminders/reminder_orchestrator.dart';
import 'package:notion_app/bootstrap/notification_navigation_coordinator.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/core/providers/wifi_map_providers.dart';

/// Application-level orchestration for reminder scheduling + event (Wi‑Fi / geofence) engine.
///
/// Owns startup and lifecycle hooks so UI widgets stay thin. Does **not** implement
/// killed-state background work — see [ReminderEventBackgroundPort].
class ReminderEventLifecycleCoordinator {
  ReminderEventLifecycleCoordinator(this._ref);

  final Ref _ref;

  DateTime? _pausedAt;

  ReminderOrchestrator get _orchestrator => _ref.read(reminderOrchestratorProvider);
  ReminderEventEngine get _engine => _ref.read(reminderEventEngineProvider);

  /// Cold start: zoned notifications + navigation flush + foreground monitors + recovery sample.
  Future<void> onAppStarted() async {
    try {
      await _orchestrator.resyncAllScheduledReminders();
      NotificationNavigationCoordinator.flushPendingLaunchPayload();
      await _engine.startForeground();
      await _refreshWifiSnapshotBestEffort();
      await _engine.recoverAfterForeground(
        reason: 'cold_start',
        pausedDuration: null,
      );
    } catch (e, st) {
      debugPrint('ReminderEventLifecycleCoordinator.onAppStarted failed: $e\n$st');
    }
  }

  void onAppLifecycleChanged(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _pausedAt = DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      final paused = _pausedAt;
      _pausedAt = null;
      unawaited(_onResumed(paused));
    }
  }

  Future<void> _onResumed(DateTime? pausedAt) async {
    try {
      await _refreshWifiSnapshotBestEffort();
      final dur = pausedAt != null ? DateTime.now().difference(pausedAt) : null;
      await _engine.recoverAfterForeground(
        reason: 'resume',
        pausedDuration: dur,
      );
    } catch (e, st) {
      debugPrint('ReminderEventLifecycleCoordinator._onResumed failed: $e\n$st');
    }
  }

  Future<void> _refreshWifiSnapshotBestEffort() async {
    try {
      _ref.invalidate(currentWifiNetworkSnapshotProvider);
      await _ref.read(currentWifiNetworkSnapshotProvider.future);
    } catch (_) {}
  }
}
