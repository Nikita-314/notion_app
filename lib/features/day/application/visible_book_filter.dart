import 'package:flutter_riverpod/flutter_riverpod.dart';

/// When null, [JournalRepository.watchDayEntryItems] includes every visible book.
/// When non-null and non-empty, only those book ids. Empty set yields no rows.
final visibleBookIdsFilterProvider = StateProvider<Set<String>?>((ref) => null);
