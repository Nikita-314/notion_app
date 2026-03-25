/// Result of matching a [WifiReminderPayload] against the current radio + SSID read.
///
/// [unknown] means the device reports Wi‑Fi but SSID could not be resolved — we must
/// not infer connect/disconnect transitions from this sample alone.
enum WifiMatchResolution {
  /// Not on target network (different SSID or no Wi‑Fi link).
  noMatch,

  /// SSID known and matches the reminder target.
  onTarget,

  /// On Wi‑Fi but SSID unavailable — preserve previous runtime state; do not invent transitions.
  unknown,

  /// Device is not on a Wi‑Fi data link (e.g. cellular) — must not be treated as
  /// “disconnected from target SSID”; same as [unknown] for the state machine.
  notOnWifiLink,
}
