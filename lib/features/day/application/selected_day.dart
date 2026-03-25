import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/utils/day_key.dart';

/// Currently open calendar day (local date, time stripped).
final selectedDayProvider = StateProvider<DateTime>((ref) {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day);
});

final selectedDayKeyProvider = Provider<String>((ref) {
  return dayKeyFromDate(ref.watch(selectedDayProvider));
});
