import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/theme/journal_shadows.dart';
import 'package:notion_app/core/ui/journal_empty_state.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/features/calendar/application/calendar_providers.dart';

bool _monthHasAnyEntry(Map<String, List<String>> markers, DateTime month) {
  final lastDay = DateTime(month.year, month.month + 1, 0).day;
  for (var d = 1; d <= lastDay; d++) {
    final k = dayKeyFromDate(DateTime(month.year, month.month, d));
    if ((markers[k] ?? const []).isNotEmpty) return true;
  }
  return false;
}

/// Premium month grid — not a system date picker.
class CalendarMonthScreen extends ConsumerStatefulWidget {
  const CalendarMonthScreen({
    super.key,
    this.initialMonthKey,
  });

  /// `YYYY-MM` from route query.
  final String? initialMonthKey;

  @override
  ConsumerState<CalendarMonthScreen> createState() =>
      _CalendarMonthScreenState();
}

class _CalendarMonthScreenState extends ConsumerState<CalendarMonthScreen> {
  late DateTime _visibleMonth;

  @override
  void initState() {
    super.initState();
    if (widget.initialMonthKey != null) {
      try {
        _visibleMonth = firstDayFromMonthKey(widget.initialMonthKey!);
      } catch (_) {
        _visibleMonth = DateTime(DateTime.now().year, DateTime.now().month);
      }
    } else {
      final n = DateTime.now();
      _visibleMonth = DateTime(n.year, n.month);
    }
  }

  void _goMonth(int delta) {
    setState(() {
      _visibleMonth = DateTime(_visibleMonth.year, _visibleMonth.month + delta);
    });
  }

  Future<void> _pickYear() async {
    final controller = TextEditingController(
      text: '${_visibleMonth.year}',
    );
    final y = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Год'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(hintText: '2025'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () {
              final v = int.tryParse(controller.text.trim());
              if (v != null && v >= 1900 && v <= 2100) {
                Navigator.pop(ctx, v);
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (y != null && mounted) {
      setState(() {
        _visibleMonth = DateTime(y, _visibleMonth.month);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final markersAsync = ref.watch(monthDayMarkersProvider(_visibleMonth));
    final books = ref.watch(journalBooksProvider).valueOrNull ?? [];
    final bookColors = {
      for (final b in books) b.id: Color(b.colorArgb),
    };

    final title = DateFormat.yMMMM('ru_RU').format(_visibleMonth);
    final today = DateTime.now();
    final todayKey = dayKeyFromDate(
      DateTime(today.year, today.month, today.day),
    );

    return Scaffold(
        backgroundColor: JournalColors.paperBackground,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/day?date=$todayKey');
                          }
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: JournalColors.inkSecondary.withValues(alpha: 0.9),
                          size: 22,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Ежедневники',
                        onPressed: () => context.push('/books'),
                        icon: Icon(
                          Icons.menu_book_rounded,
                          color: JournalColors.inkSecondary.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Календарь',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: JournalColors.paperSurface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: JournalColors.paperMuted.withValues(alpha: 0.7),
                          ),
                          boxShadow: JournalShadows.card(context),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => _goMonth(-1),
                              icon: const Icon(Icons.chevron_left_rounded),
                            ),
                            Expanded(
                              child: Center(
                                child: Column(
                                  children: [
                                    Text(
                                      title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    TextButton(
                                      onPressed: _pickYear,
                                      child: Text(
                                        '${_visibleMonth.year}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              color: JournalColors.inkTertiary,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => _goMonth(1),
                              icon: const Icon(Icons.chevron_right_rounded),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            final n = DateTime.now();
                            setState(() {
                              _visibleMonth = DateTime(n.year, n.month);
                            });
                          },
                          child: const Text('Сегодня'),
                        ),
                      ),
                      markersAsync.when(
                        data: (markers) {
                          if (_monthHasAnyEntry(markers, _visibleMonth)) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 14),
                            child: JournalEmptyHintStrip(
                              text:
                                  'В этом месяце пока нет записей. Нажмите на день или вернитесь к сегодняшнему.',
                            ),
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (e, _) => const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: markersAsync.when(
                    data: (markers) => _MonthGrid(
                      visibleMonth: _visibleMonth,
                      markers: markers,
                      bookColors: bookColors,
                      todayKey: todayKey,
                      onDayTap: (dayKey) {
                        context.go('/day?date=$dayKey');
                      },
                    ),
                    loading: () => const Padding(
                      padding: EdgeInsets.all(48),
                      child: Center(
                        child: CircularProgressIndicator.adaptive(),
                      ),
                    ),
                    error: (e, _) => Text('$e'),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          ),
        ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.visibleMonth,
    required this.markers,
    required this.bookColors,
    required this.todayKey,
    required this.onDayTap,
  });

  final DateTime visibleMonth;
  final Map<String, List<String>> markers;
  final Map<String, Color> bookColors;
  final String todayKey;
  final ValueChanged<String> onDayTap;

  static const _weekdayLabels = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

  @override
  Widget build(BuildContext context) {
    final first = DateTime(visibleMonth.year, visibleMonth.month, 1);
    final daysInMonth = DateTime(visibleMonth.year, visibleMonth.month + 1, 0).day;
    final leading = (first.weekday - DateTime.monday + 7) % 7;
    final totalCells = ((leading + daysInMonth + 6) ~/ 7) * 7;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: JournalColors.paperSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: 0.65),
        ),
        boxShadow: JournalShadows.card(context),
      ),
      child: Column(
        children: [
          Row(
            children: [
              for (final w in _weekdayLabels)
                Expanded(
                  child: Center(
                    child: Text(
                      w,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: JournalColors.inkTertiary,
                            letterSpacing: 0.4,
                          ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          for (var row = 0; row < totalCells / 7; row++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  for (var col = 0; col < 7; col++)
                    Expanded(
                      child: _DayCell(
                        dayNumber: _cellDay(
                          row * 7 + col,
                          leading,
                          daysInMonth,
                        ),
                        dayKey: _cellDayKey(
                          visibleMonth,
                          row * 7 + col,
                          leading,
                          daysInMonth,
                        ),
                        markers: markers,
                        bookColors: bookColors,
                        todayKey: todayKey,
                        onTap: onDayTap,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  int? _cellDay(int index, int leading, int daysInMonth) {
    final d = index - leading + 1;
    if (index < leading || d > daysInMonth) return null;
    return d;
  }

  String? _cellDayKey(
    DateTime month,
    int index,
    int leading,
    int daysInMonth,
  ) {
    final day = _cellDay(index, leading, daysInMonth);
    if (day == null) return null;
    return dayKeyFromDate(DateTime(month.year, month.month, day));
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.dayNumber,
    required this.dayKey,
    required this.markers,
    required this.bookColors,
    required this.todayKey,
    required this.onTap,
  });

  final int? dayNumber;
  final String? dayKey;
  final Map<String, List<String>> markers;
  final Map<String, Color> bookColors;
  final String todayKey;
  final ValueChanged<String> onTap;

  static const int _maxDots = 4;

  @override
  Widget build(BuildContext context) {
    if (dayNumber == null || dayKey == null) {
      return const SizedBox(height: 52);
    }

    final ids = markers[dayKey] ?? const <String>[];
    final isToday = dayKey == todayKey;
    final overflow = ids.length > _maxDots ? ids.length - _maxDots : 0;
    final showIds = ids.take(_maxDots).toList();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onTap(dayKey!),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isToday
                  ? JournalColors.accentSoft.withValues(alpha: 0.55)
                  : Colors.transparent,
              width: isToday ? 1.4 : 0,
            ),
            color: isToday
                ? JournalColors.accentSoft.withValues(alpha: 0.06)
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$dayNumber',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: JournalColors.inkPrimary,
                    ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 14,
                child: ids.isEmpty
                    ? const SizedBox.shrink()
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (final id in showIds)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 1.5),
                              child: Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: bookColors[id] ??
                                      JournalColors.inkTertiary.withValues(
                                        alpha: 0.45,
                                      ),
                                ),
                              ),
                            ),
                          if (overflow > 0)
                            Text(
                              '+$overflow',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    fontSize: 9,
                                    color: JournalColors.inkTertiary,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
