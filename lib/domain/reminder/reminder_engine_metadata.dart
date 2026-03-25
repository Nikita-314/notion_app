/// Persisted singleton metadata for reminder engine reliability / diagnostics.
class ReminderEngineMetadata {
  const ReminderEngineMetadata({
    required this.id,
    this.lastAndroidBootRescheduleUtc,
    this.lastForegroundRecoveryUtc,
    this.monitoringGapDetected = false,
    this.monitoringGapNoteRu,
    this.nativeGeofenceSlotsRegistered = 0,
    this.lastLifecycleRecoveryReason,
  });

  static const String singletonId = 'singleton';

  final String id;
  final DateTime? lastAndroidBootRescheduleUtc;
  final DateTime? lastForegroundRecoveryUtc;
  final bool monitoringGapDetected;
  final String? monitoringGapNoteRu;
  final int nativeGeofenceSlotsRegistered;
  final String? lastLifecycleRecoveryReason;

  ReminderEngineMetadata copyWith({
    DateTime? lastAndroidBootRescheduleUtc,
    DateTime? lastForegroundRecoveryUtc,
    bool? monitoringGapDetected,
    String? monitoringGapNoteRu,
    int? nativeGeofenceSlotsRegistered,
    String? lastLifecycleRecoveryReason,
  }) {
    return ReminderEngineMetadata(
      id: id,
      lastAndroidBootRescheduleUtc:
          lastAndroidBootRescheduleUtc ?? this.lastAndroidBootRescheduleUtc,
      lastForegroundRecoveryUtc:
          lastForegroundRecoveryUtc ?? this.lastForegroundRecoveryUtc,
      monitoringGapDetected: monitoringGapDetected ?? this.monitoringGapDetected,
      monitoringGapNoteRu: monitoringGapNoteRu ?? this.monitoringGapNoteRu,
      nativeGeofenceSlotsRegistered:
          nativeGeofenceSlotsRegistered ?? this.nativeGeofenceSlotsRegistered,
      lastLifecycleRecoveryReason:
          lastLifecycleRecoveryReason ?? this.lastLifecycleRecoveryReason,
    );
  }
}
