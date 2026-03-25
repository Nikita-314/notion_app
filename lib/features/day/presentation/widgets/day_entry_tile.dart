import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:notion_app/core/reminder/reminder_presentation.dart';
import 'package:notion_app/core/reminder/reminder_snooze_formatter.dart';
import 'package:notion_app/core/reminder/reminder_visual_tokens.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/theme/task_status_colors.dart';
import 'package:notion_app/domain/day/day_entry_item.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';
import 'package:notion_app/features/day/presentation/day_entry_formatters.dart';
import 'package:notion_app/features/day/presentation/day_list_density_tokens.dart';
import 'package:notion_app/features/day/presentation/widgets/remind_later_sheet.dart';

/// Collapsed: entry preview (title + notes, truncated). Expanded: notes, reminder, compact actions.
class DayEntryTile extends StatefulWidget {
  const DayEntryTile({
    super.key,
    required this.item,
    required this.bookTitle,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onToggle,
    required this.onOpenEditor,
    required this.onSaveNotes,
    required this.preferences,
    required this.density,
    this.showCarriedChip = true,
    this.onRemindLater,
    this.onClearSnooze,
    this.onReminderQuickEdit,
    this.onDelete,
  });

  final DayEntryItem item;
  final AppUserPreferences preferences;
  final DayListDensityTokens density;
  /// When carried tasks are mixed into main list, still show carry affordance.
  final bool showCarriedChip;

  final String bookTitle;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final ValueChanged<bool> onToggle;
  final VoidCallback onOpenEditor;
  final Future<void> Function(String notes) onSaveNotes;

  final Future<void> Function(SnoozePreset preset)? onRemindLater;
  final Future<void> Function()? onClearSnooze;

  /// Tap reminder block in expanded state — quick time / geo / Wi‑Fi editors.
  final Future<void> Function()? onReminderQuickEdit;

  /// Swipe-left destructive action (explicit tap on the red action).
  final Future<void> Function()? onDelete;

  @override
  State<DayEntryTile> createState() => _DayEntryTileState();
}

class _DayEntryTileState extends State<DayEntryTile> {
  late final TextEditingController _noteController;
  final FocusNode _noteFocus = FocusNode();
  bool _editingNotes = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.item.displayEntry.notes ?? '');
  }

  @override
  void didUpdateWidget(covariant DayEntryTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.displayEntry.updatedAt != widget.item.displayEntry.updatedAt &&
        !_editingNotes) {
      _noteController.text = widget.item.displayEntry.notes ?? '';
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    _noteFocus.dispose();
    super.dispose();
  }

  Future<void> _commitNotes() async {
    if (!_editingNotes) return;
    final t = _noteController.text.trim();
    final cur = widget.item.displayEntry.notes?.trim() ?? '';
    if (t == cur) {
      if (mounted) setState(() => _editingNotes = false);
      return;
    }
    await widget.onSaveNotes(_noteController.text);
    if (mounted) {
      HapticFeedback.selectionClick();
      setState(() => _editingNotes = false);
    }
  }

  void _cancelNotesEdit() {
    _noteController.text = widget.item.displayEntry.notes ?? '';
    setState(() => _editingNotes = false);
    _noteFocus.unfocus();
  }

  Future<void> _handleHeaderTap() async {
    if (_editingNotes) {
      await _commitNotes();
    }
    if (!mounted) return;
    widget.onToggleExpand();
  }

  String _collapsedEntryPreview(JournalEntry e) {
    final title = e.title.trim();
    final notes = (e.notes ?? '').trim();
    if (title.isEmpty && notes.isEmpty) return 'Без названия';
    if (notes.isEmpty) return title;
    if (title.isEmpty) return notes;
    return '$title\n$notes';
  }

  ReminderPresentation? _presentation() {
    final hint = widget.item.reminderHint;
    if (hint == null) return null;
    final snooze = widget.item.activeSnooze;
    final active = snooze != null && snooze.isActive;
    return ReminderPresentation.fromDayHint(
      kind: hint.kind,
      compactPrimary: hint.compactSummary,
      secondaryLine: hint.secondaryLine,
      snoozeLine: active ? ReminderSnoozeFormatter.activeLine(snooze) : null,
      snoozeCompactChip: active ? ReminderSnoozeFormatter.compactChip(snooze) : null,
    );
  }

  void _hapticLight() {
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = widget.density;
    final e = widget.item.displayEntry;
    final done = e.isCompleted;
    final hint = widget.item.reminderHint;
    final presentation = _presentation();
    final canReminderActions =
        hint != null && !done && widget.onRemindLater != null;

    final delete = widget.onDelete;
    final tileBody = AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: widget.isExpanded
              ? JournalColors.paperSurface.withValues(alpha: 0.96)
              : JournalColors.paperSurface.withValues(alpha: 0.44),
          border: Border.all(
            color: widget.isExpanded
                ? JournalColors.paperMuted.withValues(alpha: 0.62)
                : JournalColors.paperMuted.withValues(alpha: 0.42),
          ),
          boxShadow: [
            BoxShadow(
              color: JournalColors.shadow.withValues(
                alpha: widget.isExpanded ? 0.11 : 0.06,
              ),
              blurRadius: widget.isExpanded ? 22 : 14,
              offset: Offset(0, widget.isExpanded ? 9 : 4),
              spreadRadius: -2,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            t.tileInnerX,
            t.tileInnerTop,
            t.tileInnerX,
            widget.isExpanded ? t.tileExpandedBottom : t.tileInnerBottom,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: t.checkboxVisualSize,
                height: t.checkboxVisualSize,
                child: Checkbox(
                  value: done,
                  onChanged: (v) {
                    _hapticLight();
                    widget.onToggle(v ?? false);
                  },
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                ),
              ),
              SizedBox(width: t.leadingGapAfterCheckbox),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _handleHeaderTap,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 200),
                              style: theme.textTheme.bodyLarge!.copyWith(
                                fontWeight: FontWeight.w600,
                                height: t.titleLineHeight,
                                decoration: done
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: JournalColors.inkTertiary
                                    .withValues(alpha: 0.72),
                                decorationThickness: 1.1,
                                color: TaskStatusColorResolver.titleColor(
                                  entry: e,
                                  prefs: widget.preferences,
                                ),
                              ),
                              child: Text(
                                _collapsedEntryPreview(e),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          if (widget.showCarriedChip &&
                              widget.item.kind == DayEntryKind.carriedOver) ...[
                            const SizedBox(width: 6),
                            _CarriedChip(fontSize: t.badgeFontSize),
                          ],
                          if (_recurringBadgeLabel(widget.item) != null) ...[
                            const SizedBox(width: 6),
                            _RecurringBadge(
                              label: _recurringBadgeLabel(widget.item)!,
                              fontSize: t.badgeFontSize,
                              subtle: widget.item.kind ==
                                  DayEntryKind.recurringOccurrence,
                            ),
                          ],
                          const SizedBox(width: 2),
                          AnimatedRotation(
                            duration: const Duration(milliseconds: 200),
                            turns: widget.isExpanded ? 0.5 : 0,
                            child: Icon(
                              Icons.expand_more_rounded,
                              size: 21,
                              color: JournalColors.inkTertiary.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: t.subtitleGapBelowTitle),
                    Text(
                      _subtitleLine(widget.bookTitle, widget.item, e),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: JournalColors.inkTertiary,
                        height: 1.25,
                        letterSpacing: 0.15,
                        fontSize: t.subtitleSize,
                      ),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: widget.isExpanded
                          ? _ExpandedPanel(
                              density: t,
                              theme: theme,
                              e: e,
                              presentation: presentation,
                              editingNotes: _editingNotes,
                              noteController: _noteController,
                              noteFocus: _noteFocus,
                              canReminderActions: canReminderActions,
                              onClearSnooze: widget.onClearSnooze,
                              onCancelNotes: _cancelNotesEdit,
                              onCommitNotes: () async {
                                await _commitNotes();
                                _noteFocus.unfocus();
                              },
                              onStartEditNotes: () {
                                setState(() => _editingNotes = true);
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  _noteFocus.requestFocus();
                                });
                              },
                              onOpenEditor: widget.onOpenEditor,
                              onReminderQuickEdit: widget.onReminderQuickEdit,
                              onShowRemindSheet: () {
                                showRemindLaterSheet(
                                  context,
                                  onSelect: widget.onRemindLater!,
                                );
                              },
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
    );

    return Padding(
      padding: EdgeInsets.only(bottom: t.tileOuterBottom),
      child: delete == null
          ? tileBody
          : ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Slidable(
                key: ValueKey<String>(widget.item.displayEntry.id),
                closeOnScroll: true,
                endActionPane: ActionPane(
                  motion: const DrawerMotion(),
                  extentRatio: 0.3,
                  children: [
                    CustomSlidableAction(
                      onPressed: (actionContext) async {
                        FocusManager.instance.primaryFocus?.unfocus();
                        await delete();
                        if (actionContext.mounted) {
                          Slidable.of(actionContext)?.close();
                        }
                      },
                      backgroundColor: const Color(0xFFC23A3A),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            size: 24,
                            color: Colors.white.withValues(alpha: 0.98),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Удалить',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.98),
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                child: tileBody,
              ),
            ),
    );
  }

  static String? _recurringBadgeLabel(DayEntryItem item) {
    switch (item.kind) {
      case DayEntryKind.recurringTemplate:
        return 'Повтор';
      case DayEntryKind.recurringOccurrence:
        return 'Повтор';
      case DayEntryKind.plain:
      case DayEntryKind.carriedOver:
        return null;
    }
  }

  static String _subtitleLine(
    String bookTitle,
    DayEntryItem item,
    JournalEntry e,
  ) {
    final parts = <String>[];
    if (bookTitle.isNotEmpty) parts.add(bookTitle);
    if (item.kind == DayEntryKind.carriedOver) {
      final cf = DayEntryFormatters.carryFromShortRu(e.carryFromDayKey);
      if (cf != null) parts.add('из $cf');
    }
    if (item.kind == DayEntryKind.recurringOccurrence) {
      if (e.isCompleted) {
        parts.add('выполнено на этот день');
      } else {
        parts.add('вхождение в повторе');
      }
    }
    return parts.isEmpty ? '\u00A0' : parts.join(' · ');
  }
}

class _CarriedChip extends StatelessWidget {
  const _CarriedChip({required this.fontSize});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: JournalColors.accentSoft.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: JournalColors.accentLine.withValues(alpha: 0.28),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.subdirectory_arrow_right_rounded,
            size: fontSize + 2,
            color: JournalColors.accentSoft.withValues(alpha: 0.88),
          ),
          const SizedBox(width: 3),
          Text(
            'Перенесено',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: JournalColors.accentSoft,
                  fontWeight: FontWeight.w600,
                  fontSize: fontSize,
                  letterSpacing: 0.15,
                ),
          ),
        ],
      ),
    );
  }
}

class _RecurringBadge extends StatelessWidget {
  const _RecurringBadge({
    required this.label,
    required this.fontSize,
    required this.subtle,
  });

  final String label;
  final double fontSize;
  final bool subtle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: JournalColors.paperMuted.withValues(alpha: subtle ? 0.32 : 0.42),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: JournalColors.inkSecondary.withValues(alpha: subtle ? 0.85 : 0.95),
              fontWeight: FontWeight.w500,
              fontSize: fontSize,
              letterSpacing: 0.2,
            ),
      ),
    );
  }
}

class _ExpandedPanel extends StatelessWidget {
  const _ExpandedPanel({
    required this.density,
    required this.theme,
    required this.e,
    required this.presentation,
    required this.editingNotes,
    required this.noteController,
    required this.noteFocus,
    required this.canReminderActions,
    required this.onClearSnooze,
    required this.onCancelNotes,
    required this.onCommitNotes,
    required this.onStartEditNotes,
    required this.onOpenEditor,
    required this.onReminderQuickEdit,
    required this.onShowRemindSheet,
  });

  final DayListDensityTokens density;
  final ThemeData theme;
  final JournalEntry e;
  final ReminderPresentation? presentation;
  final bool editingNotes;
  final TextEditingController noteController;
  final FocusNode noteFocus;
  final bool canReminderActions;
  final Future<void> Function()? onClearSnooze;
  final VoidCallback onCancelNotes;
  final Future<void> Function() onCommitNotes;
  final VoidCallback onStartEditNotes;
  final VoidCallback onOpenEditor;
  final Future<void> Function()? onReminderQuickEdit;
  final VoidCallback onShowRemindSheet;

  @override
  Widget build(BuildContext context) {
    final hasNote = e.notes?.trim().isNotEmpty ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: density.expandedTopGap),
        if (editingNotes)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: onCancelNotes,
                child: Text(
                  'Отмена',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: JournalColors.inkTertiary,
                  ),
                ),
              ),
              TextButton(
                onPressed: onCommitNotes,
                child: Text(
                  'Готово',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: JournalColors.accentSoft,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: editingNotes
                  ? TextField(
                      controller: noteController,
                      focusNode: noteFocus,
                      maxLines: density.noteFieldMaxLines,
                      minLines: 2,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.48,
                        color: JournalColors.inkSecondary,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: JournalColors.paperMuted.withValues(alpha: 0.2),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        hintText: 'Заметка — коснитесь поля ниже, чтобы редактировать',
                        hintStyle: theme.textTheme.bodyMedium?.copyWith(
                          color: JournalColors.inkTertiary,
                          fontStyle: FontStyle.italic,
                          height: 1.4,
                        ),
                      ),
                      onEditingComplete: onCommitNotes,
                    )
                  : GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onStartEditNotes,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2, bottom: 4, right: 4),
                        child: Text(
                          hasNote ? e.notes!.trim() : 'Добавить заметку',
                          maxLines: hasNote ? 12 : 2,
                          overflow: TextOverflow.fade,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.48,
                            color: hasNote
                                ? JournalColors.inkSecondary
                                : JournalColors.inkTertiary,
                            fontStyle:
                                hasNote ? FontStyle.normal : FontStyle.italic,
                          ),
                        ),
                      ),
                    ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: JournalColors.paperSurface.withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: JournalColors.accentLine.withValues(alpha: 0.28),
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onOpenEditor();
                },
                borderRadius: BorderRadius.circular(999),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.tune_rounded,
                        size: 17,
                        color: JournalColors.accentSoft.withValues(alpha: 0.98),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Все поля',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: JournalColors.inkSecondary,
                          letterSpacing: 0.15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ),
          ],
        ),
        if (presentation != null) ...[
          SizedBox(height: density.expandedSectionGap),
          if (onReminderQuickEdit != null) ...[
            ReminderVisualTokens.dayExpandedReminderSurface(
              context,
              kind: presentation!.kind,
              primary: presentation!.primaryLine,
              secondary: presentation!.secondaryLine,
              onTap: () async {
                HapticFeedback.lightImpact();
                await onReminderQuickEdit!();
              },
            ),
          ] else
            ReminderVisualTokens.expandedSummaryRow(
              context,
              kind: presentation!.kind,
              primary: presentation!.primaryLine,
              secondary: presentation!.secondaryLine,
            ),
        ],
        if (presentation?.hasActiveSnooze == true &&
            presentation?.snoozeLine != null) ...[
          SizedBox(height: density.expandedSectionGap * 0.65),
          ReminderVisualTokens.snoozeStatusChip(
            context,
            line: presentation!.snoozeLine!,
            onClear: onClearSnooze == null
                ? null
                : () {
                    HapticFeedback.selectionClick();
                    onClearSnooze!();
                  },
          ),
        ],
        if (canReminderActions) ...[
          SizedBox(height: density.expandedSectionGap * 0.55),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () {
                HapticFeedback.selectionClick();
                onShowRemindSheet();
              },
              icon: Icon(
                Icons.schedule_send_outlined,
                size: 17,
                color: JournalColors.accentLine.withValues(alpha: 0.92),
              ),
              label: const Text('Напомнить позже'),
              style: TextButton.styleFrom(
                foregroundColor: JournalColors.accentLine,
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
