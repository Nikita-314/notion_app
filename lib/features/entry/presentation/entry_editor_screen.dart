import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/theme/task_status_colors.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/features/day/presentation/day_entry_formatters.dart';
import 'package:notion_app/domain/entities/journal_book.dart';
import 'package:notion_app/domain/enums/journal_entry_source_type.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/reminder/reminder_payload_validator.dart';
import 'package:notion_app/features/entry/application/entry_editor_notifier.dart';
import 'package:notion_app/features/entry/application/entry_editor_state.dart';
import 'package:notion_app/features/entry/application/entry_recurrence_preset.dart';
import 'package:notion_app/features/entry/presentation/widgets/editor_section_card.dart';
import 'package:notion_app/features/entry/presentation/widgets/entry_reminder_editor.dart';

enum _LeaveAction { cancel, discard, save }

/// Premium task editor — single entry focus, sectioned layout, no “form wall”.
class EntryEditorScreen extends ConsumerWidget {
  const EntryEditorScreen({super.key, required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(entryEditorProvider(entryId));

    return async.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator.adaptive()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('$e')),
      ),
      data: (state) => _EntryEditorBody(entryId: entryId, state: state),
    );
  }
}

class _EntryEditorBody extends ConsumerStatefulWidget {
  const _EntryEditorBody({
    required this.entryId,
    required this.state,
  });

  final String entryId;
  final EntryEditorState state;

  @override
  ConsumerState<_EntryEditorBody> createState() => _EntryEditorBodyState();
}

class _EntryEditorBodyState extends ConsumerState<_EntryEditorBody> {
  late final TextEditingController _titleController;
  late final TextEditingController _notesController;
  late final TextEditingController _unifiedController;
  late final TextEditingController _checklistController;

  /// Last persisted snapshot (notifier updates [draft] on every keystroke, so we
  /// cannot compare controllers to [draft] for dirty state).
  late String _baselineTitle;
  late String _baselineNotes;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.state.draft.title);
    _notesController = TextEditingController(text: widget.state.draft.notes ?? '');
    _unifiedController = TextEditingController(
      text: _mergeEntryText(widget.state.draft.title, widget.state.draft.notes),
    );
    _checklistController = TextEditingController();
    _baselineTitle = widget.state.draft.title;
    _baselineNotes = widget.state.draft.notes ?? '';
    void mark() {
      if (mounted) setState(() {});
    }

    _titleController.addListener(mark);
    _notesController.addListener(mark);
    _unifiedController.addListener(_onUnifiedTextChanged);
    _unifiedController.addListener(mark);
  }

  @override
  void didUpdateWidget(covariant _EntryEditorBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state.draft.updatedAt != widget.state.draft.updatedAt) {
      _titleController.text = widget.state.draft.title;
      _notesController.text = widget.state.draft.notes ?? '';
      _unifiedController.text = _mergeEntryText(
        widget.state.draft.title,
        widget.state.draft.notes,
      );
      _baselineTitle = widget.state.draft.title;
      _baselineNotes = widget.state.draft.notes ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _unifiedController.dispose();
    _checklistController.dispose();
    super.dispose();
  }

  static String _mergeEntryText(String title, String? notes) {
    final t = title;
    final n = (notes ?? '').trim();
    if (t.trim().isEmpty && n.isEmpty) return '';
    if (n.isEmpty) return title;
    if (t.trim().isEmpty) return n;
    return '$title\n$n';
  }

  static String _firstLine(String s) {
    final i = s.indexOf('\n');
    if (i < 0) return s;
    return s.substring(0, i);
  }

  static String _restAfterFirstLine(String s) {
    final i = s.indexOf('\n');
    if (i < 0) return '';
    return s.substring(i + 1);
  }

  void _onUnifiedTextChanged() {
    final split = ref.read(appUserPreferencesProvider).valueOrNull?.entryEditorSplitFields ?? false;
    if (split) return;
    final notifier = ref.read(entryEditorProvider(widget.entryId).notifier);
    final t = _firstLine(_unifiedController.text);
    final n = _restAfterFirstLine(_unifiedController.text);
    notifier.setTitle(t);
    notifier.setNotes(n.isEmpty ? null : n);
  }

  bool _isDirty(bool splitFields) {
    if (splitFields) {
      return _titleController.text != _baselineTitle ||
          _notesController.text != _baselineNotes;
    }
    final t = _firstLine(_unifiedController.text);
    final rest = _restAfterFirstLine(_unifiedController.text);
    final notesComparable = rest;
    return t != _baselineTitle || notesComparable != _baselineNotes;
  }

  Future<void> _toggleSplitFields(BuildContext context) async {
    final repo = ref.read(appPreferencesRepositoryProvider);
    final cur = await repo.getCurrent();
    final next = !cur.entryEditorSplitFields;
    final notifier = ref.read(entryEditorProvider(widget.entryId).notifier);
    if (next) {
      _titleController.text = _firstLine(_unifiedController.text);
      _notesController.text = _restAfterFirstLine(_unifiedController.text);
      notifier.setTitle(_titleController.text);
      notifier.setNotes(_notesController.text.isEmpty ? null : _notesController.text);
    } else {
      final u = _mergeEntryText(_titleController.text, _notesController.text);
      _unifiedController.text = u;
      notifier.setTitle(_firstLine(u));
      final rest = _restAfterFirstLine(u);
      notifier.setNotes(rest.isEmpty ? null : rest);
    }
    await repo.save(cur.copyWith(entryEditorSplitFields: next));
    if (context.mounted) setState(() {});
  }

  Future<void> _persistAndExit(BuildContext context) async {
    final notifier = ref.read(entryEditorProvider(widget.entryId).notifier);
    final split = ref.read(appUserPreferencesProvider).valueOrNull?.entryEditorSplitFields ?? false;
    if (!split) {
      _titleController.text = _firstLine(_unifiedController.text);
      _notesController.text = _restAfterFirstLine(_unifiedController.text);
    }
    notifier.setTitle(_titleController.text);
    notifier.setNotes(_notesController.text.isEmpty ? null : _notesController.text);
    try {
      await notifier.save();
      _baselineTitle = _titleController.text;
      _baselineNotes = _notesController.text;
      if (context.mounted) {
        HapticFeedback.lightImpact();
        context.pop();
      }
    } on ReminderValidationException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    }
  }

  Future<void> _onBackPressed(BuildContext context) async {
    final split = ref.read(appUserPreferencesProvider).valueOrNull?.entryEditorSplitFields ?? false;
    if (!_isDirty(split)) {
      if (context.mounted) context.pop();
      return;
    }
    final action = await showDialog<_LeaveAction>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Сохранить изменения?'),
        content: const Text(
          'Текст записи отличается от сохранённой версии.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, _LeaveAction.cancel),
            child: const Text('Продолжить редактирование'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, _LeaveAction.discard),
            child: const Text('Не сохранять'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, _LeaveAction.save),
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
    if (!context.mounted || action == null || action == _LeaveAction.cancel) {
      return;
    }
    if (action == _LeaveAction.discard) {
      if (context.mounted) context.pop();
      return;
    }
    await _persistAndExit(context);
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(entryEditorProvider(widget.entryId).notifier);
    final booksAsync = ref.watch(journalBooksProvider);
    final prefs = ref.watch(appUserPreferencesProvider).valueOrNull ??
        AppUserPreferences.defaults;
    final s = widget.state;
    final theme = Theme.of(context);
    final topInset = MediaQuery.paddingOf(context).top;
    const stickyBarBodyH = 52.0;
    final scrollTopPad = topInset + stickyBarBodyH;

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          await _onBackPressed(context);
        },
        child: Scaffold(
          backgroundColor: JournalColors.paperBackground,
          body: Stack(
            clipBehavior: Clip.none,
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(18, scrollTopPad, 18, 8),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (_hasCarryMeta(s)) ...[
                            _CarryBanner(state: s),
                            const SizedBox(height: 12),
                          ],
                          booksAsync.when(
                          data: (books) => _EditorMetaRow(
                            dayKey: s.draft.dayDate,
                            books: books,
                            selectedBookId: s.draft.bookId,
                            onBookChanged: notifier.setBookId,
                          ),
                          loading: () => const SizedBox(height: 22),
                          error: (e, _) => const SizedBox.shrink(),
                        ),
                        const SizedBox(height: 14),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () => _toggleSplitFields(context),
                            icon: Icon(
                              prefs.entryEditorSplitFields
                                  ? Icons.notes_rounded
                                  : Icons.vertical_split_outlined,
                              size: 18,
                              color: JournalColors.inkTertiary,
                            ),
                            label: Text(
                              prefs.entryEditorSplitFields
                                  ? 'Одно поле'
                                  : 'Заголовок и заметка отдельно',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: JournalColors.accentLine.withValues(alpha: 0.92),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (prefs.entryEditorSplitFields) ...[
                          TextField(
                            controller: _titleController,
                            onChanged: notifier.setTitle,
                            textCapitalization: TextCapitalization.sentences,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              height: 1.22,
                              letterSpacing: -0.3,
                              color: TaskStatusColorResolver.titleColor(
                                entry: s.draft,
                                prefs: prefs,
                              ),
                            ),
                            decoration: InputDecoration(
                              hintText: 'Заголовок',
                              hintStyle: theme.textTheme.headlineMedium?.copyWith(
                                color: JournalColors.inkTertiary.withValues(alpha: 0.5),
                                fontWeight: FontWeight.w500,
                                letterSpacing: -0.2,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _notesController,
                            onChanged: notifier.setNotes,
                            minLines: 2,
                            maxLines: 10,
                            textCapitalization: TextCapitalization.sentences,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              height: 1.5,
                              color: JournalColors.inkSecondary,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Заметка',
                              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                                color: JournalColors.inkTertiary.withValues(alpha: 0.75),
                                height: 1.5,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ] else
                          TextField(
                            controller: _unifiedController,
                            minLines: 3,
                            maxLines: 14,
                            textCapitalization: TextCapitalization.sentences,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              height: 1.5,
                              color: JournalColors.inkSecondary,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Заметка',
                              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                                color: JournalColors.inkTertiary.withValues(alpha: 0.75),
                                height: 1.5,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.only(top: 22, bottom: 6),
                          child: Divider(
                            height: 1,
                            thickness: 0.5,
                            color: JournalColors.paperMuted.withValues(alpha: 0.85),
                          ),
                        ),
                        EntryReminderSection(entryId: widget.entryId),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
                  sliver: SliverToBoxAdapter(
                    child: Material(
                      color: JournalColors.paperMuted.withValues(alpha: 0.42),
                      borderRadius: BorderRadius.circular(18),
                      child: Theme(
                        data: theme.copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          initiallyExpanded: false,
                          tilePadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                          ),
                          collapsedShape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                          ),
                          iconColor: JournalColors.inkSecondary,
                          collapsedIconColor: JournalColors.inkTertiary,
                          title: Text(
                            'Дополнительно',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.2,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              _additionalSectionSummaryLine(s),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: JournalColors.inkTertiary,
                                height: 1.25,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                          children: [
                            _StatusChips(
                              current: s.draft.visualStatus,
                              onChanged: notifier.setVisualStatus,
                            ),
                            const SizedBox(height: 12),
                            _ColorPalette(
                              selected: s.draft.colorOverrideArgb,
                              onSelect: notifier.setColorOverride,
                            ),
                            const SizedBox(height: 4),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                'Выполнено',
                                style: theme.textTheme.bodyMedium,
                              ),
                              value: s.draft.isCompleted,
                              onChanged: notifier.setCompleted,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Повтор',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: JournalColors.inkTertiary,
                                letterSpacing: 0.35,
                              ),
                            ),
                            const SizedBox(height: 8),
                            _RecurrencePicker(
                              current: s.recurrencePreset,
                              onChanged: notifier.setRecurrencePreset,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
                  sliver: SliverToBoxAdapter(
                    child: EditorSectionCard(
                      subtle: true,
                      title: 'Чеклист',
                      subtitle: 'Шаги внутри записи',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (s.checklist.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                'Добавьте шаги ниже или соберите из строк текста (в одном поле — всё после первой строки; в двух полях — из заметки).',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: JournalColors.inkTertiary,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          if (_nonEmptyNoteLines().length >= 2)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton.icon(
                                  onPressed: () =>
                                      _importChecklistLinesFromNotes(notifier),
                                  icon: Icon(
                                    Icons.playlist_add_check_rounded,
                                    size: 18,
                                    color: JournalColors.accentSoft,
                                  ),
                                  label: Text(
                                    'Собрать из текста (${_nonEmptyNoteLines().length} строк)',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: JournalColors.accentSoft,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          for (final item in s.checklist)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.45),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: JournalColors.paperMuted.withValues(
                                      alpha: 0.85,
                                    ),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.04),
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  dense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 2,
                                  ),
                                  leading: Checkbox(
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    value: item.isDone,
                                    onChanged: (v) {
                                      HapticFeedback.selectionClick();
                                      notifier.toggleChecklistLine(
                                        item.id,
                                        v ?? false,
                                      );
                                    },
                                  ),
                                  title: Text(
                                    item.title,
                                    style: TextStyle(
                                      decoration: item.isDone
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: item.isDone
                                          ? JournalColors.inkTertiary
                                          : JournalColors.inkPrimary,
                                      fontSize: 15,
                                      height: 1.35,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                      color: JournalColors.inkTertiary,
                                    ),
                                    onPressed: () =>
                                        notifier.deleteChecklistLine(item.id),
                                  ),
                                ),
                              ),
                            ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _checklistController,
                                  style: theme.textTheme.bodyMedium,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    hintText: 'Новый шаг — Enter',
                                    hintStyle: TextStyle(
                                      color: JournalColors.inkTertiary
                                          .withValues(alpha: 0.85),
                                    ),
                                    filled: true,
                                    fillColor:
                                        JournalColors.paperMuted.withValues(alpha: 0.2),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(
                                        color: JournalColors.paperMuted.withValues(
                                          alpha: 0.65,
                                        ),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(
                                        color: JournalColors.accentSoft.withValues(
                                          alpha: 0.55,
                                        ),
                                      ),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 12,
                                    ),
                                    isDense: true,
                                  ),
                                  onSubmitted: (v) => _addChecklist(notifier, v),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton.filled(
                                style: IconButton.styleFrom(
                                  backgroundColor: JournalColors.accentSoft,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () => _addChecklist(
                                  notifier,
                                  _checklistController.text,
                                ),
                                icon: const Icon(Icons.add_rounded, size: 22),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
                  sliver: SliverToBoxAdapter(
                    child: EditorSectionCard(
                      subtle: true,
                      title: 'Вложения',
                      subtitle: 'Файлы и ссылки к записи',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: JournalColors.paperMuted.withValues(alpha: 0.28),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: JournalColors.paperMuted.withValues(alpha: 0.65),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.folder_open_rounded,
                                    size: 22,
                                    color: JournalColors.inkSecondary.withValues(
                                      alpha: 0.9,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          s.attachments.isEmpty
                                              ? 'Пока без файлов'
                                              : '${s.attachments.length} вложений',
                                          style: theme.textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: -0.1,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          s.attachments.isEmpty
                                              ? 'Загрузка с устройства и облако — в ближайших обновлениях.'
                                              : 'Список ниже; полное управление — позже.',
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            color: JournalColors.inkTertiary,
                                            height: 1.35,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.55),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: JournalColors.accentLine.withValues(
                                          alpha: 0.45,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      s.attachments.isEmpty ? 'Скоро' : 'Черновик',
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: JournalColors.inkSecondary,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (s.attachments.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            ...s.attachments.map(
                              (a) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.insert_drive_file_outlined,
                                      size: 18,
                                      color: JournalColors.inkTertiary,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            a.title ?? 'Вложение',
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: JournalColors.inkPrimary,
                                            ),
                                          ),
                                          Text(
                                            a.kind.name,
                                            style: theme.textTheme.labelSmall?.copyWith(
                                              color: JournalColors.inkTertiary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                  sliver: SliverToBoxAdapter(
                    child: TextButton.icon(
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Удалить запись?'),
                            content: const Text(
                              'Это действие нельзя отменить.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Отмена'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text('Удалить'),
                              ),
                            ],
                          ),
                        );
                        if (ok == true && context.mounted) {
                          await notifier.deleteEntry();
                          if (context.mounted) context.pop();
                        }
                      },
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: const Text('Удалить запись'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: JournalColors.paperBackground.withValues(alpha: 0.72),
                    border: Border(
                      bottom: BorderSide(
                        color: JournalColors.paperMuted.withValues(alpha: 0.55),
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    height: topInset + stickyBarBodyH,
                    child: Padding(
                      padding: EdgeInsets.only(top: topInset, left: 10, right: 10),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => _onBackPressed(context),
                            icon: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: JournalColors.inkSecondary.withValues(alpha: 0.9),
                              size: 22,
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => _persistAndExit(context),
                            child: Text(
                              'Готово',
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: _isDirty(prefs.entryEditorSplitFields)
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: JournalColors.accentSoft,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
  }

  void _addChecklist(EntryEditorNotifier notifier, String raw) {
    final t = raw.trim();
    if (t.isEmpty) return;
    notifier.addChecklistLine(t);
    _checklistController.clear();
  }

  /// Non-empty lines in the note field — used for a one-tap checklist import.
  List<String> _nonEmptyNoteLines() {
    final split = ref.read(appUserPreferencesProvider).valueOrNull?.entryEditorSplitFields ?? false;
    final raw = split
        ? _notesController.text
        : _restAfterFirstLine(_unifiedController.text);
    return raw
        .split(RegExp(r'\r?\n'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  void _importChecklistLinesFromNotes(EntryEditorNotifier notifier) {
    final lines = _nonEmptyNoteLines();
    if (lines.length < 2) return;
    for (final line in lines) {
      notifier.addChecklistLine(line);
    }
    HapticFeedback.lightImpact();
  }

  bool _hasCarryMeta(EntryEditorState s) {
    return s.draft.carryFromDayKey != null ||
        s.draft.originEntryId != null ||
        s.draft.sourceType != JournalEntrySourceType.plain;
  }

  /// One- or two-line preview when «Дополнительно» is collapsed.
  String _additionalSectionSummaryLine(EntryEditorState s) {
    final statusLabel = switch (s.draft.visualStatus) {
      JournalEntryVisualStatus.normal => 'Обычная',
      JournalEntryVisualStatus.completed => 'Завершена',
      JournalEntryVisualStatus.important => 'Важная',
      JournalEntryVisualStatus.hard => 'Сложная',
      JournalEntryVisualStatus.deferred => 'Отложена',
    };
    final repeatShort = switch (s.recurrencePreset) {
      EntryRecurrencePreset.none => 'без повтора',
      EntryRecurrencePreset.daily => 'каждый день',
      EntryRecurrencePreset.weekly => 'раз в неделю',
      EntryRecurrencePreset.monthly => 'раз в месяц',
      EntryRecurrencePreset.custom => 'своя схема',
    };
    final done = s.draft.isCompleted ? '✓' : '○';
    final tint = s.draft.colorOverrideArgb != null ? 'цвет' : '';
    if (tint.isEmpty) {
      return '$statusLabel · $done · $repeatShort';
    }
    return '$statusLabel · $done · $repeatShort · $tint';
  }
}

String _sourceTypeLabelRu(JournalEntrySourceType t) {
  return switch (t) {
    JournalEntrySourceType.plain => 'Создана вручную',
    JournalEntrySourceType.carriedOver => 'Перенесена с другого дня',
    JournalEntrySourceType.recurringInstance => 'Экземпляр повторения',
    JournalEntrySourceType.recurringTemplate => 'Шаблон повторения',
    JournalEntrySourceType.migrated => 'Импортирована',
    JournalEntrySourceType.duplicated => 'Копия записи',
  };
}

class _CarryBanner extends StatelessWidget {
  const _CarryBanner({required this.state});

  final EntryEditorState state;

  @override
  Widget build(BuildContext context) {
    final s = state.draft;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: JournalColors.paperMuted.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: JournalColors.accentLine.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Источник',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: JournalColors.inkTertiary,
                  letterSpacing: 0.6,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            _sourceTypeLabelRu(s.sourceType),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (s.carryFromDayKey != null)
            Text(
              'Перенесено с ${DayEntryFormatters.carryFromShortRu(s.carryFromDayKey) ?? s.carryFromDayKey}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          if (s.originEntryId != null)
            Text(
              'Исходная запись: ${s.originEntryId!.substring(0, 8)}…',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: JournalColors.inkTertiary,
                  ),
            ),
        ],
      ),
    );
  }
}

class _EditorMetaRow extends StatelessWidget {
  const _EditorMetaRow({
    required this.dayKey,
    required this.books,
    required this.selectedBookId,
    required this.onBookChanged,
  });

  final String dayKey;
  final List<JournalBook> books;
  final String selectedBookId;
  final ValueChanged<String> onBookChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String dateLine;
    try {
      final d = dateFromDayKey(dayKey);
      dateLine = DateFormat('EEE, d MMM', 'ru_RU').format(d);
    } catch (_) {
      dateLine = dayKey;
    }

    if (books.isEmpty) {
      return Text(
        dateLine,
        style: theme.textTheme.labelMedium?.copyWith(
          color: JournalColors.inkTertiary,
          letterSpacing: 0.15,
        ),
      );
    }

    final book = books.firstWhere(
      (b) => b.id == selectedBookId,
      orElse: () => books.first,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          dateLine,
          style: theme.textTheme.labelMedium?.copyWith(
            color: JournalColors.inkTertiary,
            letterSpacing: 0.15,
          ),
        ),
        Text(
          ' · ',
          style: theme.textTheme.labelMedium?.copyWith(
            color: JournalColors.inkTertiary.withValues(alpha: 0.55),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                isDense: true,
                alignment: AlignmentDirectional.centerEnd,
                borderRadius: BorderRadius.circular(16),
                value: book.id,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: JournalColors.inkSecondary,
                  fontWeight: FontWeight.w500,
                ),
                icon: Icon(
                  Icons.expand_more_rounded,
                  size: 18,
                  color: JournalColors.inkTertiary,
                ),
                items: books
                    .map(
                      (b) => DropdownMenuItem(
                        value: b.id,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(b.colorArgb),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(child: Text(b.title, overflow: TextOverflow.ellipsis)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) onBookChanged(v);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusChips extends StatelessWidget {
  const _StatusChips({
    required this.current,
    required this.onChanged,
  });

  final JournalEntryVisualStatus current;
  final ValueChanged<JournalEntryVisualStatus> onChanged;

  static const _labels = {
    JournalEntryVisualStatus.normal: 'Обычная',
    JournalEntryVisualStatus.completed: 'Завершена',
    JournalEntryVisualStatus.important: 'Важная',
    JournalEntryVisualStatus.hard: 'Сложная',
    JournalEntryVisualStatus.deferred: 'Отложена',
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _labels.entries.map((e) {
        final sel = current == e.key;
        return ChoiceChip(
          label: Text(e.value),
          selected: sel,
          onSelected: (_) => onChanged(e.key),
          selectedColor: JournalColors.accentSoft.withValues(alpha: 0.18),
          labelStyle: TextStyle(
            color: sel ? JournalColors.accentSoft : JournalColors.inkSecondary,
            fontWeight: sel ? FontWeight.w600 : FontWeight.w500,
          ),
          side: BorderSide(
            color: sel
                ? JournalColors.accentSoft.withValues(alpha: 0.45)
                : JournalColors.paperMuted,
          ),
        );
      }).toList(),
    );
  }
}

class _ColorPalette extends StatelessWidget {
  const _ColorPalette({
    required this.selected,
    required this.onSelect,
  });

  final int? selected;
  final ValueChanged<int?> onSelect;

  static const _swatches = [
    0xFF6B8E7F,
    0xFF8B7355,
    0xFF5C6B7A,
    0xFF7A6B8E,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Цвет строки',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: JournalColors.inkSecondary,
              ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (final c in _swatches)
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () {
                    if (selected == c) {
                      onSelect(null);
                    } else {
                      onSelect(c);
                    }
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(c),
                      border: Border.all(
                        color: selected == c
                            ? JournalColors.inkPrimary
                            : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: JournalColors.shadow.withValues(alpha: 0.12),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            TextButton(
              onPressed: () => onSelect(null),
              child: const Text('Сбросить'),
            ),
          ],
        ),
      ],
    );
  }
}

class _RecurrencePicker extends StatelessWidget {
  const _RecurrencePicker({
    required this.current,
    required this.onChanged,
  });

  final EntryRecurrencePreset current;
  final ValueChanged<EntryRecurrencePreset> onChanged;

  static const _labels = {
    EntryRecurrencePreset.none: 'Нет',
    EntryRecurrencePreset.daily: 'Каждый день',
    EntryRecurrencePreset.weekly: 'Каждую неделю',
    EntryRecurrencePreset.monthly: 'Каждый месяц',
    EntryRecurrencePreset.custom: 'Своя схема',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _labels.entries.map((e) {
            final disabled = e.key == EntryRecurrencePreset.custom;
            final sel = current == e.key;
            return ChoiceChip(
              label: Text(e.value),
              selected: sel,
              onSelected: disabled
                  ? null
                  : (_) => onChanged(e.key),
              disabledColor: JournalColors.paperMuted.withValues(alpha: 0.5),
              selectedColor: JournalColors.accentSoft.withValues(alpha: 0.18),
              labelStyle: TextStyle(
                color: disabled
                    ? JournalColors.inkTertiary.withValues(alpha: 0.6)
                    : (sel
                        ? JournalColors.accentSoft
                        : JournalColors.inkSecondary),
              ),
            );
          }).toList(),
        ),
        if (current == EntryRecurrencePreset.custom)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Расширенные правила — скоро',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: JournalColors.inkTertiary,
                  ),
            ),
          ),
      ],
    );
  }
}
