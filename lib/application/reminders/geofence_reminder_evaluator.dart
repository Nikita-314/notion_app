import 'package:geolocator/geolocator.dart';
import 'package:notion_app/domain/reminder/reminder_event_runtime_state.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// Debounce after a transition intent — dampens rapid GPS updates; not part of editor payload.
const int kGeofenceTransitionDebounceSeconds = 60;

abstract final class GeofenceReminderEvaluator {
  static double distanceMeters(
    GeofenceReminderPayload p,
    double lat,
    double lng,
  ) {
    return Geolocator.distanceBetween(
      p.latitude,
      p.longitude,
      lat,
      lng,
    );
  }

  /// Simple radius test (no hysteresis).
  static bool isInside(GeofenceReminderPayload p, double lat, double lng) {
    return distanceMeters(p, lat, lng) <= p.radiusMeters;
  }

  /// Hysteresis band around [radiusMeters]: inside the inner band ⇒ inside; outside the
  /// outer band ⇒ outside; in between ⇒ keep [previousInside] to avoid boundary chatter.
  static bool classifyInside({
    required double distanceMeters,
    required double radiusMeters,
    required bool? previousInside,
  }) {
    final h = (radiusMeters * 0.12).clamp(8.0, 40.0);
    if (previousInside == null) {
      return distanceMeters <= radiusMeters;
    }
    final inner = (radiusMeters - h).clamp(0.0, double.infinity);
    final outer = radiusMeters + h;
    if (distanceMeters <= inner) return true;
    if (distanceMeters >= outer) return false;
    return previousInside;
  }

  static GeofenceTickResult tick({
    required ReminderEventRuntimeState state,
    required GeofenceReminderPayload payload,
    required bool? inside,
    required DateTime nowUtc,
    required bool deliveryAllowed,
  }) {
    if (inside == null) {
      return GeofenceTickResult(state: state, shouldFire: false);
    }

    const stability = Duration(seconds: kGeofenceTransitionDebounceSeconds);

    Duration pendingAfterEnter(GeofenceReminderPayload payload) {
      final m = payload.enterDelayMinutes.clamp(0, 24 * 60);
      final user = Duration(minutes: m);
      return user > Duration.zero ? user : stability;
    }

    Duration pendingAfterExit(GeofenceReminderPayload payload) {
      final m = payload.exitDelayMinutes.clamp(0, 24 * 60);
      final user = Duration(minutes: m);
      return user > Duration.zero ? user : stability;
    }

    bool pendingValid(String kind) {
      if (kind == ReminderEventRuntimeState.geoPendingEnter) return inside;
      if (kind == ReminderEventRuntimeState.geoPendingExit) return !inside;
      return false;
    }

    var s = state;

    if (s.geoPendingKind != null &&
        s.geoPendingDeadlineUtc != null &&
        !nowUtc.isBefore(s.geoPendingDeadlineUtc!)) {
      if (deliveryAllowed && pendingValid(s.geoPendingKind!)) {
        final next = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: s.wifiOnTarget,
          wifiPendingKind: s.wifiPendingKind,
          wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: inside,
          geoPendingKind: null,
          geoPendingDeadlineUtc: null,
          geoLastFiredAtUtc: nowUtc,
          updatedAtUtc: nowUtc,
        );
        return GeofenceTickResult(state: next, shouldFire: true);
      }
      s = ReminderEventRuntimeState(
        entryId: s.entryId,
        wifiOnTarget: s.wifiOnTarget,
        wifiPendingKind: s.wifiPendingKind,
        wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
        wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
        geoInside: inside,
        geoPendingKind: null,
        geoPendingDeadlineUtc: null,
        geoLastFiredAtUtc: s.geoLastFiredAtUtc,
        updatedAtUtc: nowUtc,
      );
    }

    if (s.geoInside == null && s.geoPendingKind == null) {
      s = ReminderEventRuntimeState(
        entryId: s.entryId,
        wifiOnTarget: s.wifiOnTarget,
        wifiPendingKind: s.wifiPendingKind,
        wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
        wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
        geoInside: inside,
        geoPendingKind: null,
        geoPendingDeadlineUtc: null,
        geoLastFiredAtUtc: s.geoLastFiredAtUtc,
        updatedAtUtc: nowUtc,
      );
      return GeofenceTickResult(state: s, shouldFire: false);
    }

    final prev = s.geoInside;
    if (s.geoPendingKind == null && prev != null && prev != inside) {
      if (!prev && inside && payload.triggerOnEnter) {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: s.wifiOnTarget,
          wifiPendingKind: s.wifiPendingKind,
          wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: inside,
          geoPendingKind: ReminderEventRuntimeState.geoPendingEnter,
          geoPendingDeadlineUtc: nowUtc.add(pendingAfterEnter(payload)),
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
      } else if (prev && !inside && payload.triggerOnExit) {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: s.wifiOnTarget,
          wifiPendingKind: s.wifiPendingKind,
          wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: inside,
          geoPendingKind: ReminderEventRuntimeState.geoPendingExit,
          geoPendingDeadlineUtc: nowUtc.add(pendingAfterExit(payload)),
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
      } else {
        s = ReminderEventRuntimeState(
          entryId: s.entryId,
          wifiOnTarget: s.wifiOnTarget,
          wifiPendingKind: s.wifiPendingKind,
          wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
          wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
          geoInside: inside,
          geoPendingKind: null,
          geoPendingDeadlineUtc: null,
          geoLastFiredAtUtc: s.geoLastFiredAtUtc,
          updatedAtUtc: nowUtc,
        );
      }
    } else {
      s = ReminderEventRuntimeState(
        entryId: s.entryId,
        wifiOnTarget: s.wifiOnTarget,
        wifiPendingKind: s.wifiPendingKind,
        wifiPendingDeadlineUtc: s.wifiPendingDeadlineUtc,
        wifiLastFiredAtUtc: s.wifiLastFiredAtUtc,
        geoInside: inside,
        geoPendingKind: s.geoPendingKind,
        geoPendingDeadlineUtc: s.geoPendingDeadlineUtc,
        geoLastFiredAtUtc: s.geoLastFiredAtUtc,
        updatedAtUtc: nowUtc,
      );
    }

    return GeofenceTickResult(state: s, shouldFire: false);
  }
}

class GeofenceTickResult {
  const GeofenceTickResult({
    required this.state,
    required this.shouldFire,
  });

  final ReminderEventRuntimeState state;
  final bool shouldFire;
}
