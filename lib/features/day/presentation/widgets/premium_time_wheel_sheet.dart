import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

/// Premium dual-wheel picker: **hours** left, **minutes** right.
Future<void> showPremiumTimeWheelSheet({
  required BuildContext context,
  required DateTime initialDate,
  required int initialMinutesFromMidnight,
  required Future<void> Function(String dateKey, int minutesFromMidnight) onApply,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _PremiumTimeWheelContent(
      initialDate: initialDate,
      initialMinutesFromMidnight: initialMinutesFromMidnight,
      onApply: onApply,
    ),
  );
}

class _PremiumTimeWheelContent extends StatefulWidget {
  const _PremiumTimeWheelContent({
    required this.initialDate,
    required this.initialMinutesFromMidnight,
    required this.onApply,
  });

  final DateTime initialDate;
  final int initialMinutesFromMidnight;
  final Future<void> Function(String dateKey, int minutesFromMidnight) onApply;

  @override
  State<_PremiumTimeWheelContent> createState() => _PremiumTimeWheelContentState();
}

class _PremiumTimeWheelContentState extends State<_PremiumTimeWheelContent> {
  late DateTime _date;
  late int _minutes;

  late FixedExtentScrollController _hourCtrl;
  late FixedExtentScrollController _minuteCtrl;

  @override
  void initState() {
    super.initState();
    _date = DateTime(
      widget.initialDate.year,
      widget.initialDate.month,
      widget.initialDate.day,
    );
    _minutes = widget.initialMinutesFromMidnight.clamp(0, 23 * 60 + 59);
    _hourCtrl = FixedExtentScrollController(initialItem: _minutes ~/ 60);
    _minuteCtrl = FixedExtentScrollController(initialItem: _minutes % 60);
  }

  @override
  void dispose() {
    _hourCtrl.dispose();
    _minuteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        decoration: BoxDecoration(
          color: JournalColors.paperSurface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: JournalColors.shadow.withValues(alpha: 0.18),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: JournalColors.paperMuted,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Время напоминания',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close_rounded, color: JournalColors.inkTertiary),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _DateStrip(
                date: _date,
                onPickDate: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _date,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                    locale: const Locale('ru', 'RU'),
                  );
                  if (picked != null) {
                    setState(() => _date = picked);
                  }
                },
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 220,
              child: Row(
                children: [
                  Expanded(
                    child: _WheelColumn(
                      label: 'Часы',
                      child: CupertinoPicker(
                        scrollController: _hourCtrl,
                        itemExtent: 40,
                        diameterRatio: 1.05,
                        squeeze: 1.05,
                        onSelectedItemChanged: (i) {
                          setState(() {
                            final curM = _minutes % 60;
                            _minutes = (i * 60 + curM).clamp(0, 23 * 60 + 59);
                          });
                        },
                        children: [
                          for (var hh = 0; hh < 24; hh++)
                            Center(
                              child: Text(
                                hh.toString().padLeft(2, '0'),
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 36),
                    child: Text(
                      ':',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: JournalColors.inkTertiary,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  ),
                  Expanded(
                    child: _WheelColumn(
                      label: 'Минуты',
                      child: CupertinoPicker(
                        scrollController: _minuteCtrl,
                        itemExtent: 40,
                        diameterRatio: 1.05,
                        squeeze: 1.05,
                        onSelectedItemChanged: (i) {
                          setState(() {
                            final curH = _minutes ~/ 60;
                            _minutes = (curH * 60 + i).clamp(0, 23 * 60 + 59);
                          });
                        },
                        children: [
                          for (var mm = 0; mm < 60; mm++)
                            Center(
                              child: Text(
                                mm.toString().padLeft(2, '0'),
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
              child: FilledButton(
                onPressed: () async {
                  final dk =
                      '${_date.year.toString().padLeft(4, '0')}-${_date.month.toString().padLeft(2, '0')}-${_date.day.toString().padLeft(2, '0')}';
                  HapticFeedback.lightImpact();
                  await widget.onApply(dk, _minutes);
                  if (context.mounted) Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: JournalColors.accentSoft,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Применить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.date,
    required this.onPickDate,
  });

  final DateTime date;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Material(
      color: JournalColors.paperMuted.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onPickDate,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 18, color: JournalColors.inkSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${date.day.toString().padLeft(2, '0')}.'
                  '${date.month.toString().padLeft(2, '0')}.${date.year}',
                  style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: JournalColors.inkTertiary, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _WheelColumn extends StatelessWidget {
  const _WheelColumn({
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: JournalColors.inkTertiary,
                letterSpacing: 0.4,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 4),
        Expanded(child: child),
      ],
    );
  }
}
