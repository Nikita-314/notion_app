import 'package:notion_app/domain/day/day_entry_item.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/preferences/day_completed_list_mode.dart';

/// Applies day-list UX preferences on top of repository ordering.
abstract final class DayListPresenter {
  static List<DayEntryItem> apply(
    List<DayEntryItem> items,
    AppUserPreferences prefs,
  ) {
    if (items.isEmpty) return items;

    var working = items;

    if (prefs.dayCompletedMode == DayCompletedListMode.hideCompleted) {
      working = [
        for (final i in working)
          if (!i.displayEntry.isCompleted) i,
      ];
    }

    final main = <DayEntryItem>[];
    final carried = <DayEntryItem>[];
    for (final i in working) {
      if (i.kind == DayEntryKind.carriedOver) {
        carried.add(i);
      } else {
        main.add(i);
      }
    }

    if (prefs.dayCompletedMode == DayCompletedListMode.completedAtBottom) {
      _sortIncompleteThenCompleted(main);
      _sortIncompleteThenCompleted(carried);
    }

    if (prefs.groupCarriedSection) {
      return [...main, ...carried];
    }
    return [...main, ...carried];
  }

  static void _sortIncompleteThenCompleted(List<DayEntryItem> items) {
    items.sort((a, b) {
      final ac = a.displayEntry.isCompleted;
      final bc = b.displayEntry.isCompleted;
      if (ac != bc) {
        return ac ? 1 : -1;
      }
      return _compareByExistingRules(a, b);
    });
  }

  static int _compareByExistingRules(DayEntryItem a, DayEntryItem b) {
    final aE = a.displayEntry;
    final bE = b.displayEntry;
    final aTimed = aE.timeOfDayMinutes != null;
    final bTimed = bE.timeOfDayMinutes != null;
    if (aTimed != bTimed) {
      return aTimed ? -1 : 1;
    }
    if (aTimed && bTimed) {
      final c = aE.timeOfDayMinutes!.compareTo(bE.timeOfDayMinutes!);
      if (c != 0) return c;
    }
    final c2 = aE.manualPosition.compareTo(bE.manualPosition);
    if (c2 != 0) return c2;
    return aE.createdAt.compareTo(bE.createdAt);
  }
}
