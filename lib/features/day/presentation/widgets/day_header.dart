import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/utils/day_key.dart';

class DayHeader extends StatelessWidget {
  const DayHeader({
    super.key,
    required this.date,
    required this.onOpenCalendar,
    this.onOpenSettings,
  });

  final DateTime date;
  final VoidCallback onOpenCalendar;
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final title = DateFormat.yMMMMEEEEd('ru_RU').format(date);
    final subtitle = DateFormat('d MMMM', 'ru_RU').format(date);

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 4, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, anim) => FadeTransition(
                opacity: anim,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.04),
                    end: Offset.zero,
                  ).animate(anim),
                  child: child,
                ),
              ),
              child: Column(
                key: ValueKey<String>(dayKeyFromDate(date)),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: JournalColors.inkTertiary,
                          letterSpacing: 0.2,
                        ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onOpenSettings != null)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onOpenSettings,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Icon(
                        Icons.tune_rounded,
                        color: JournalColors.inkSecondary.withValues(alpha: 0.82),
                        size: 24,
                      ),
                    ),
                  ),
                ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onOpenCalendar,
                  customBorder: const CircleBorder(),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Icon(
                      Icons.calendar_month_rounded,
                      color: JournalColors.inkSecondary.withValues(alpha: 0.85),
                      size: 26,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
