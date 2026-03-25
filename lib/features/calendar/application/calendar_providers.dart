import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/app_providers.dart';

/// Month grid markers: dayKey -> distinct visible book ids (sorted).
final monthDayMarkersProvider =
    StreamProvider.family<Map<String, List<String>>, DateTime>((ref, month) {
  final y = month.year;
  final m = month.month;
  return ref.watch(journalRepositoryProvider).watchMonthDayBookIds(y, m);
});
