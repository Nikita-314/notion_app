import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/theme/journal_shadows.dart';
import 'package:notion_app/core/ui/journal_empty_state.dart';
import 'package:notion_app/data/local/journal_constants.dart';
import 'package:notion_app/domain/entities/journal_book.dart';
import 'package:notion_app/features/books/presentation/widgets/book_form_sheet.dart';

class BooksManageScreen extends ConsumerWidget {
  const BooksManageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booksAsync = ref.watch(journalBooksProvider);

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
                            context.go('/calendar');
                          }
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: JournalColors.inkSecondary.withValues(alpha: 0.9),
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Ежедневники',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: booksAsync.when(
                    data: (books) {
                      final onlyDefault = books.length == 1 &&
                          books.first.id == kDefaultJournalBookId;
                      if (!onlyDefault) return const SizedBox.shrink();
                      return JournalEmptyHintStrip(
                        text:
                            'Один ежедневник по умолчанию — добавьте темы кнопкой «+» или оставьте как есть.',
                      );
                    },
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: booksAsync.when(
                  data: (books) => SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final b = books[index];
                        final isDefault = b.id == kDefaultJournalBookId;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _BookCard(
                            book: b,
                            isDefault: isDefault,
                            onEdit: () => showBookFormSheet(
                              context,
                              existing: b,
                            ),
                          ),
                        );
                      },
                      childCount: books.length,
                    ),
                  ),
                  loading: () => const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(48),
                      child: Center(
                        child: CircularProgressIndicator.adaptive(),
                      ),
                    ),
                  ),
                  error: (e, _) => SliverToBoxAdapter(child: Text('$e')),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
        floatingActionButton: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: JournalShadows.fab(),
          ),
          child: FloatingActionButton(
            onPressed: () => showBookFormSheet(context),
            elevation: 0,
            backgroundColor: JournalColors.accentSoft,
            foregroundColor: Colors.white,
            child: const Icon(Icons.add_rounded),
          ),
        ),
    );
  }
}

class _BookCard extends ConsumerWidget {
  const _BookCard({
    required this.book,
    required this.isDefault,
    required this.onEdit,
  });

  final JournalBook book;
  final bool isDefault;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(book.colorArgb),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (isDefault)
                  Text(
                    'Системный',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: JournalColors.inkTertiary,
                        ),
                  ),
              ],
            ),
          ),
          Switch.adaptive(
            value: book.isVisible,
            onChanged: (v) {
              ref.read(journalRepositoryProvider).updateBook(
                    id: book.id,
                    isVisible: v,
                  );
            },
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
    );
  }
}
