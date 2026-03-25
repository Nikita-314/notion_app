import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/preferences/day_list_presenter.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/domain/day/day_entry_item.dart';
import 'package:notion_app/features/day/application/selected_day.dart';
import 'package:notion_app/features/day/application/visible_book_filter.dart';

/// Stream of day list for a fixed [dayKey] — used by swipe preview + selected day.
final dayEntryItemsForDayKeyProvider =
    StreamProvider.family<List<DayEntryItem>, String>((ref, dayKey) async* {
  final repo = ref.watch(journalRepositoryProvider);
  final prefsRepo = ref.watch(appPreferencesRepositoryProvider);
  final filter = ref.watch(visibleBookIdsFilterProvider);
  await for (final items in repo.watchDayEntryItems(
    dayKey,
    visibleBookIds: filter,
  )) {
    final prefs = await prefsRepo.getCurrent();
    if (items.isEmpty) {
      yield items;
      continue;
    }
    final ids = items.map((e) => e.editorEntryId).toSet();
    final snoozes = await repo.getActiveReminderSnoozes(ids);
    final merged = [
      for (final i in items)
        i.copyWith(
          activeSnooze: snoozes[i.editorEntryId],
        ),
    ];
    yield DayListPresenter.apply(merged, prefs);
  }
});

/// Active calendar day — delegates to [dayEntryItemsForDayKeyProvider].
final dayEntryItemsProvider = Provider<AsyncValue<List<DayEntryItem>>>((ref) {
  final dayKey = dayKeyFromDate(ref.watch(selectedDayProvider));
  return ref.watch(dayEntryItemsForDayKeyProvider(dayKey));
});
