import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/application/reminders/snooze_schedule_calculator.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/preferences/day_completed_list_mode.dart';
import 'package:notion_app/domain/preferences/day_phase_minute_slots.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/data/local/journal_constants.dart';
import 'package:notion_app/domain/day/day_entry_completion_target.dart';
import 'package:notion_app/domain/day/day_entry_item.dart';
import 'package:notion_app/domain/entities/journal_book.dart';
import 'package:notion_app/features/day/application/day_entries_notifier.dart';
import 'package:notion_app/features/day/application/selected_day.dart';
import 'package:notion_app/features/day/presentation/day_list_density_tokens.dart';
import 'package:notion_app/features/day/presentation/widgets/day_entry_tile.dart';
import 'package:notion_app/features/day/presentation/widgets/day_header.dart';
import 'package:notion_app/features/day/presentation/widgets/day_screen_sections.dart';
import 'package:notion_app/features/day/presentation/widgets/day_reminder_quick_actions.dart';
import 'package:notion_app/features/day/presentation/widgets/empty_day_placeholder.dart';
import 'package:notion_app/features/day/presentation/widgets/journal_page_card.dart';

class DayScreen extends ConsumerStatefulWidget {
  const DayScreen({super.key});

  @override
  ConsumerState<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends ConsumerState<DayScreen> {
  String? _lastRouteDateSynced;
  final Set<String> _expandedEntryIds = {};
  late final PageController _dayPageController;
  bool _ignoreDayPageCallback = false;

  @override
  void initState() {
    super.initState();
    _dayPageController = PageController(initialPage: 1);
  }

  @override
  void dispose() {
    _dayPageController.dispose();
    super.dispose();
  }

  void _onDayPageChanged(int index) {
    if (_ignoreDayPageCallback) return;
    if (index == 1) return;
    final cur = ref.read(selectedDayProvider);
    final base = DateTime(cur.year, cur.month, cur.day);
    if (index == 0) {
      ref.read(selectedDayProvider.notifier).state =
          base.subtract(const Duration(days: 1));
    } else if (index == 2) {
      ref.read(selectedDayProvider.notifier).state =
          base.add(const Duration(days: 1));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_dayPageController.hasClients) {
        _ignoreDayPageCallback = true;
        _dayPageController.jumpToPage(1);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _ignoreDayPageCallback = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final routeDate = GoRouterState.of(context).uri.queryParameters['date'];
    if (routeDate != null && routeDate != _lastRouteDateSynced) {
      _lastRouteDateSynced = routeDate;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          ref.read(selectedDayProvider.notifier).state =
              dateFromDayKey(routeDate);
        } catch (_) {}
      });
    }

    final day = ref.watch(selectedDayProvider);
    ref.listen<DateTime>(selectedDayProvider, (prev, next) {
      if (prev == null || prev == next) return;
      setState(() => _expandedEntryIds.clear());
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_dayPageController.hasClients) {
          _ignoreDayPageCallback = true;
          _dayPageController.jumpToPage(1);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _ignoreDayPageCallback = false;
          });
        }
      });
    });
    final booksAsync = ref.watch(journalBooksProvider);
    final bookTitles = {
      for (final b in booksAsync.valueOrNull ?? const <JournalBook>[])
        b.id: b.title,
    };
    final dayNorm = DateTime(day.year, day.month, day.day);

    return Scaffold(
        backgroundColor: JournalColors.paperBackground,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        JournalColors.accentSoft.withValues(alpha: 0.065),
                        JournalColors.paperBackground,
                        JournalColors.paperBackground,
                      ],
                      stops: const [0.0, 0.18, 1.0],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(
                    child: PageView(
                      controller: _dayPageController,
                      physics: PageScrollPhysics(
                        parent: defaultTargetPlatform == TargetPlatform.android
                            ? const ClampingScrollPhysics()
                            : const BouncingScrollPhysics(),
                      ),
                      onPageChanged: _onDayPageChanged,
                      children: [
                        _buildDayPage(
                          context,
                          dayNorm.subtract(const Duration(days: 1)),
                          bookTitles,
                        ),
                        _buildDayPage(context, dayNorm, bookTitles),
                        _buildDayPage(
                          context,
                          dayNorm.add(const Duration(days: 1)),
                          bookTitles,
                        ),
                      ],
                    ),
                  ),
                  // Above PageView in both paint order and hit testing (Stack tests
                  // last child first). Scaffold's floatingActionButton slot can lose
                  // taps when compositing with custom BackdropFilter FABs.
                  Align(
                    alignment: Alignment.bottomRight,
                    child: _JournalFab(
                      onPressed: () => _onAdd(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }

  Widget _buildDayPage(
    BuildContext context,
    DateTime day,
    Map<String, String> bookTitles,
  ) {
    final itemsAsync =
        ref.watch(dayEntryItemsForDayKeyProvider(dayKeyFromDate(day)));
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
          sliver: SliverToBoxAdapter(
            child: DayHeader(
              date: day,
              onOpenCalendar: () {
                final m = monthKeyFromYearMonth(day.year, day.month);
                context.push('/calendar?month=$m');
              },
              onOpenSettings: () => context.push('/settings'),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 132),
          sliver: SliverToBoxAdapter(
            child: JournalPageCard(
              child: itemsAsync.when(
                data: (items) {
                  final prefs = ref.watch(appUserPreferencesProvider).valueOrNull ??
                      AppUserPreferences.defaults;
                  final tokens = DayListDensityTokens.from(prefs);
                  if (items.isEmpty) {
                    return const EmptyDayPlaceholder();
                  }
                  if (!prefs.groupCarriedSection) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          _sectionLabel(day),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: JournalColors.inkTertiary,
                                letterSpacing: 1.1,
                              ),
                        ),
                        SizedBox(height: tokens.sectionSpacing * 0.55),
                        ..._tilesForSection(
                          context,
                          items,
                          prefs,
                          tokens,
                          bookTitles,
                        ),
                      ],
                    );
                  }
                  final main = <DayEntryItem>[];
                  final carried = <DayEntryItem>[];
                  for (final i in items) {
                    if (i.isCarriedSection) {
                      carried.add(i);
                    } else {
                      main.add(i);
                    }
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (main.isNotEmpty) ...[
                        Text(
                          _sectionLabel(day),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: JournalColors.inkTertiary,
                                letterSpacing: 1.1,
                              ),
                        ),
                        SizedBox(height: tokens.sectionSpacing * 0.55),
                        ..._tilesForSection(
                          context,
                          main,
                          prefs,
                          tokens,
                          bookTitles,
                        ),
                      ],
                      if (carried.isNotEmpty) ...[
                        if (main.isNotEmpty)
                          SizedBox(height: tokens.sectionSpacing),
                        DayCarriedSectionHeader(tokens: tokens),
                        SizedBox(height: tokens.sectionSpacing * 0.45),
                        ..._tilesForSection(
                          context,
                          carried,
                          prefs,
                          tokens,
                          bookTitles,
                        ),
                      ],
                    ],
                  );
                },
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                ),
                error: (err, _) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'Не удалось загрузить записи',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Partitions list when «завершённые вниз» — subtle divider + [DayCompletedSubheader].
  List<Widget> _tilesForSection(
    BuildContext context,
    List<DayEntryItem> sectionItems,
    AppUserPreferences prefs,
    DayListDensityTokens tokens,
    Map<String, String> bookTitles,
  ) {
    final atBottom =
        prefs.dayCompletedMode == DayCompletedListMode.completedAtBottom;
    if (!atBottom) {
      return [
        for (final item in sectionItems)
          _dayEntryTile(
            context: context,
            item: item,
            prefs: prefs,
            tokens: tokens,
            bookTitles: bookTitles,
          ),
      ];
    }
    final active = sectionItems.where((e) => !e.displayEntry.isCompleted).toList();
    final done = sectionItems.where((e) => e.displayEntry.isCompleted).toList();
    return [
      for (final item in active)
        _dayEntryTile(
          context: context,
          item: item,
          prefs: prefs,
          tokens: tokens,
          bookTitles: bookTitles,
        ),
      if (done.isNotEmpty) ...[
        DayCompletedSubheader(tokens: tokens),
        for (final item in done)
          _dayEntryTile(
            context: context,
            item: item,
            prefs: prefs,
            tokens: tokens,
            bookTitles: bookTitles,
          ),
      ],
    ];
  }

  Widget _dayEntryTile({
    required BuildContext context,
    required DayEntryItem item,
    required AppUserPreferences prefs,
    required DayListDensityTokens tokens,
    required Map<String, String> bookTitles,
  }) {
    return DayEntryTile(
      item: item,
      preferences: prefs,
      density: tokens,
      showCarriedChip: item.kind == DayEntryKind.carriedOver,
      bookTitle: bookTitles[item.displayEntry.bookId] ?? '',
      isExpanded: _expandedEntryIds.contains(item.editorEntryId),
      onToggleExpand: () {
        HapticFeedback.selectionClick();
        setState(() {
          final id = item.editorEntryId;
          if (_expandedEntryIds.contains(id)) {
            _expandedEntryIds.remove(id);
          } else {
            _expandedEntryIds.add(id);
          }
        });
      },
      onToggle: (v) async {
        final prefsNow = ref.read(appUserPreferencesProvider).valueOrNull ??
            AppUserPreferences.defaults;
        await ref.read(journalRepositoryProvider).toggleDayEntryCompletion(
              item.completionTarget,
              v,
            );
        await ref.read(reminderOrchestratorProvider).resyncAllScheduledReminders();
        await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
        if (!context.mounted) return;
        if (v &&
            prefsNow.dayCompletedMode == DayCompletedListMode.hideCompleted) {
          HapticFeedback.lightImpact();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
              content: const Text(
                'Задача скрыта из списка — так задано в настройках дня.',
              ),
              action: SnackBarAction(
                label: 'Отменить',
                onPressed: () async {
                  await ref.read(journalRepositoryProvider).toggleDayEntryCompletion(
                        item.completionTarget,
                        false,
                      );
                  await ref
                      .read(reminderOrchestratorProvider)
                      .resyncAllScheduledReminders();
                  await ref
                      .read(reminderEventEngineProvider)
                      .resyncActiveEventReminders();
                },
              ),
            ),
          );
        }
      },
      onOpenEditor: () {
        context.push('/entry/${item.editorEntryId}');
      },
      onSaveNotes: (notes) async {
        await ref.read(journalRepositoryProvider).updateEntryNotes(
              item.editorEntryId,
              notes,
            );
      },
      onRemindLater: item.reminderHint != null && !item.displayEntry.isCompleted
          ? (preset) => _applySnoozeFromDay(context, item.editorEntryId, preset)
          : null,
      onClearSnooze: item.activeSnooze != null && item.activeSnooze!.isActive
          ? () => _clearSnoozeFromDay(context, item.editorEntryId)
          : null,
      onReminderQuickEdit: item.reminderHint != null && !item.displayEntry.isCompleted
          ? () => openDayReminderQuickEditForKind(
                context: context,
                ref: ref,
                entryId: item.editorEntryId,
                kind: item.reminderHint!.kind,
              )
          : null,
      onDelete: () => _deleteDayEntry(context, item),
    );
  }

  Future<void> _deleteDayEntry(BuildContext context, DayEntryItem item) async {
    HapticFeedback.mediumImpact();
    final target = item.completionTarget;
    final messenger = ScaffoldMessenger.maybeOf(context);

    if (target is MaterialJournalEntryTarget) {
      final snapshot = await ref
          .read(journalRepositoryProvider)
          .captureMaterialEntryDeletionSnapshot(target.entryId);
      if (snapshot == null) {
        if (context.mounted) {
          messenger?.showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              margin: EdgeInsets.fromLTRB(16, 0, 16, 88),
              content: Text('Не удалось подготовить удаление'),
            ),
          );
        }
        return;
      }
      await ref.read(reminderOrchestratorProvider).cancelEntryReminder(target.entryId);
      await ref.read(journalRepositoryProvider).deleteEntry(target.entryId);

      await ref.read(reminderOrchestratorProvider).resyncAllScheduledReminders();
      await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
      ref.invalidate(reminderEngineMetadataProvider);
      ref.invalidate(dayEntryItemsProvider);

      if (!context.mounted) return;
      setState(() {
        _expandedEntryIds.remove(item.editorEntryId);
      });

      messenger?.showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
          duration: const Duration(seconds: 5),
          content: const Text('Запись удалена'),
          action: SnackBarAction(
            label: 'Отменить',
            onPressed: () async {
              await ref
                  .read(journalRepositoryProvider)
                  .restoreMaterialEntryFromSnapshot(snapshot);
              await ref.read(reminderOrchestratorProvider).resyncAllScheduledReminders();
              await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
              ref.invalidate(reminderEngineMetadataProvider);
              ref.invalidate(dayEntryItemsProvider);
            },
          ),
        ),
      );
      return;
    } else if (target is RecurringOccurrenceTarget) {
      await ref.read(journalRepositoryProvider).suppressRecurringOccurrenceOnDay(
            target.templateEntryId,
            target.occurrenceDayKey,
          );
    }

    await ref.read(reminderOrchestratorProvider).resyncAllScheduledReminders();
    await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
    ref.invalidate(reminderEngineMetadataProvider);
    ref.invalidate(dayEntryItemsProvider);

    if (!context.mounted) return;
    setState(() {
      _expandedEntryIds.remove(item.editorEntryId);
    });

    if (target is RecurringOccurrenceTarget) {
      messenger?.showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
          content: const Text('Этот день скрыт для повтора'),
          action: SnackBarAction(
            label: 'Отменить',
            onPressed: () async {
              await ref.read(journalRepositoryProvider).clearRecurringOccurrenceSuppression(
                    target.templateEntryId,
                    target.occurrenceDayKey,
                  );
              await ref.read(reminderOrchestratorProvider).resyncAllScheduledReminders();
              await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
              ref.invalidate(reminderEngineMetadataProvider);
              ref.invalidate(dayEntryItemsProvider);
            },
          ),
        ),
      );
    }
  }

  Future<void> _applySnoozeFromDay(
    BuildContext context,
    String entryId,
    SnoozePreset preset,
  ) async {
    final prefs = await ref.read(appPreferencesRepositoryProvider).getCurrent();
    final until = SnoozeScheduleCalculator.computeUntilUtc(
      preset,
      DateTime.now(),
      phaseSlots: DayPhaseMinuteSlots.fromPreferences(prefs),
    );
    await ref.read(journalRepositoryProvider).upsertReminderSnooze(
          entryId: entryId,
          untilUtc: until,
          preset: preset,
        );
    await ref.read(reminderOrchestratorProvider).syncEntryReminder(entryId);
    await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
    ref.invalidate(reminderEngineMetadataProvider);
    ref.invalidate(dayEntryItemsProvider);
    if (context.mounted) {
      HapticFeedback.lightImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
          duration: const Duration(seconds: 2),
          content: const Text('Напоминание перенесено'),
        ),
      );
    }
  }

  Future<void> _clearSnoozeFromDay(BuildContext context, String entryId) async {
    await ref.read(journalRepositoryProvider).clearReminderSnooze(entryId);
    await ref.read(reminderOrchestratorProvider).syncEntryReminder(entryId);
    await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
    ref.invalidate(reminderEngineMetadataProvider);
    ref.invalidate(dayEntryItemsProvider);
    if (context.mounted) {
      HapticFeedback.selectionClick();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
          duration: const Duration(seconds: 2),
          content: const Text('Отложение снято'),
        ),
      );
    }
  }

  static String _sectionLabel(DateTime day) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(day.year, day.month, day.day);
    if (d == today) return 'Сегодня';
    return 'Этот день';
  }

  Future<String> _resolveBookForNewEntry() async {
    final books = await ref.read(journalRepositoryProvider).getBooks();
    final visible = books.where((b) => b.isVisible).toList();
    for (final b in visible) {
      if (b.id == kDefaultJournalBookId) return kDefaultJournalBookId;
    }
    if (visible.isNotEmpty) return visible.first.id;
    return kDefaultJournalBookId;
  }

  Future<void> _onAdd(BuildContext context) async {
    final dayKey = dayKeyFromDate(ref.read(selectedDayProvider));
    final bookId = await _resolveBookForNewEntry();
    final entry = await ref.read(journalRepositoryProvider).createEntry(
          bookId: bookId,
          dayDate: dayKey,
          title: '',
        );
    if (context.mounted) {
      context.push('/entry/${entry.id}');
    }
  }
}

class _JournalFab extends StatelessWidget {
  const _JournalFab({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    final right = MediaQuery.paddingOf(context).right;
    return Padding(
      padding: EdgeInsets.only(
        bottom: bottom > 0 ? 2 : 10,
        right: right > 0 ? 2 : 6,
      ),
      // Opaque hit target: BackdropFilter + InkWell under Scaffold/PageView often
      // dropped taps on Android; this guarantees the FAB receives the gesture.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.lightImpact();
          onPressed();
        },
        child: Semantics(
          button: true,
          label: 'Новая запись',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.45),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    JournalColors.accentSoft.withValues(alpha: 0.94),
                    JournalColors.accentSoft.withValues(alpha: 0.78),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: JournalColors.accentSoft.withValues(alpha: 0.38),
                    blurRadius: 26,
                    offset: const Offset(0, 12),
                    spreadRadius: -6,
                  ),
                  BoxShadow(
                    color: JournalColors.shadow.withValues(alpha: 0.14),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 15),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_rounded, color: Colors.white, size: 25),
                    SizedBox(width: 9),
                    Text(
                      'Запись',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        letterSpacing: 0.25,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
