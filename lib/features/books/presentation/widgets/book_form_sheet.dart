import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/theme/journal_book_palette.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/data/local/journal_constants.dart';
import 'package:notion_app/domain/entities/journal_book.dart';

Future<void> showBookFormSheet(
  BuildContext context, {
  JournalBook? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _BookFormSheet(existing: existing),
  );
}

class _BookFormSheet extends ConsumerStatefulWidget {
  const _BookFormSheet({this.existing});

  final JournalBook? existing;

  @override
  ConsumerState<_BookFormSheet> createState() => _BookFormSheetState();
}

class _BookFormSheetState extends ConsumerState<_BookFormSheet> {
  late final TextEditingController _titleController;
  late int _colorArgb;
  late bool _visible;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _colorArgb = e?.colorArgb ?? JournalBookPalette.premiumArgb.first;
    _visible = e?.isVisible ?? true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    final isDefault =
        widget.existing?.id == kDefaultJournalBookId;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
        decoration: BoxDecoration(
          color: JournalColors.paperSurface,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: JournalColors.shadow.withValues(alpha: 0.18),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: JournalColors.paperMuted,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _isEdit ? 'Редактировать' : 'Новый ежедневник',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Название',
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Цвет',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: JournalColors.inkTertiary,
                    ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final c in JournalBookPalette.premiumArgb)
                    GestureDetector(
                      onTap: () => setState(() => _colorArgb = c),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(c),
                          border: Border.all(
                            color: _colorArgb == c
                                ? JournalColors.inkPrimary
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Показывать в календаре и днях'),
                subtitle: isDefault
                    ? const Text(
                        '«Личное» нельзя удалить; скрытие убирает его из вида.',
                        style: TextStyle(fontSize: 12),
                      )
                    : null,
                value: _visible,
                onChanged: (v) => setState(() => _visible = v),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Отмена'),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () async {
                      final title = _titleController.text.trim();
                      if (title.isEmpty) return;
                      final repo = ref.read(journalRepositoryProvider);
                      if (_isEdit) {
                        await repo.updateBook(
                          id: widget.existing!.id,
                          title: title,
                          colorArgb: _colorArgb,
                          isVisible: _visible,
                        );
                      } else {
                        await repo.createBook(
                          title: title,
                          colorArgb: _colorArgb,
                          isVisible: _visible,
                        );
                      }
                      if (context.mounted) Navigator.pop(context);
                    },
                    child: Text(_isEdit ? 'Сохранить' : 'Создать'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
