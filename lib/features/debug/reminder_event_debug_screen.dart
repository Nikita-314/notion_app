import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/reminders/reminder_event_diagnostics.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

/// Dev-only diagnostics for Wi‑Fi / geofence event reminders (foreground engine).
class ReminderEventDebugScreen extends ConsumerStatefulWidget {
  const ReminderEventDebugScreen({super.key});

  @override
  ConsumerState<ReminderEventDebugScreen> createState() =>
      _ReminderEventDebugScreenState();
}

class _ReminderEventDebugScreenState extends ConsumerState<ReminderEventDebugScreen> {
  ReminderEventDiagnostics? _last;
  Object? _error;
  var _loading = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final d = await ref.read(reminderEventEngineProvider).collectDiagnostics(
            reason: 'debug_screen',
            pausedDuration: null,
          );
      if (mounted) {
        setState(() {
          _last = d;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event reminders · debug'),
        actions: [
          IconButton(
            tooltip: 'Обновить',
            onPressed: _loading ? null : _reload,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: _loading
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 120),
                  Center(child: CircularProgressIndicator.adaptive()),
                ],
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  if (_error != null)
                    Text(
                      'Ошибка: $_error',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    )
                  else if (_last != null) ...[
                    Text(
                      'Возможности',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'location: ${_last!.capability.locationPermission} '
                      'service=${_last!.capability.locationServiceEnabled} '
                      'wifiReadable=${_last!.capability.wifiSsidLikelyReadable} '
                      'degraded=${_last!.capability.monitoringDegraded}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: JournalColors.inkSecondary,
                        height: 1.35,
                      ),
                    ),
                    if (_last!.capability.degradedReasonRu != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _last!.capability.degradedReasonRu!,
                        style: theme.textTheme.bodySmall?.copyWith(height: 1.35),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text('Платформа / надёжность', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Text(
                      'platform=${_last!.platformLabel}\n'
                      'bootRescheduleUtc=${_last!.engineMetadata.lastAndroidBootRescheduleUtc}\n'
                      'foregroundRecoveryUtc=${_last!.engineMetadata.lastForegroundRecoveryUtc}\n'
                      'lastRecoveryReason=${_last!.engineMetadata.lastLifecycleRecoveryReason}\n'
                      'gap=${_last!.engineMetadata.monitoringGapDetected}\n'
                      'nativeGeofenceSlots=${_last!.engineMetadata.nativeGeofenceSlotsRegistered}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: JournalColors.inkSecondary,
                        height: 1.35,
                        fontFamily: 'monospace',
                        fontSize: 11,
                      ),
                    ),
                    if (_last!.engineMetadata.monitoringGapNoteRu != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _last!.engineMetadata.monitoringGapNoteRu!,
                        style: theme.textTheme.bodySmall?.copyWith(height: 1.35),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text('Wi‑Fi', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Text(
                      _last!.wifiObservationLine,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: JournalColors.inkSecondary,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Позиция', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    Text(
                      _last!.locationLine,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: JournalColors.inkSecondary,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Runtime', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 6),
                    for (final line in _last!.runtimeLines)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          line,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontFamily: 'monospace',
                            fontSize: 11,
                            height: 1.35,
                          ),
                        ),
                      ),
                  ],
                ],
              ),
      ),
    );
  }
}
