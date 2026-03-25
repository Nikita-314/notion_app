import 'package:flutter/material.dart';
import 'package:notion_app/core/ui/journal_empty_state.dart';

class EmptyDayPlaceholder extends StatelessWidget {
  const EmptyDayPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return JournalEmptyState(
      icon: Icons.edit_note_rounded,
      title: 'Чистая страница',
      body:
          'Добавьте запись — она останется в контексте этого дня. Напоминание можно включить в редакторе.',
    );
  }
}
