import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/data/repositories/journal_repository_impl.dart';
import 'package:notion_app/domain/entities/journal_book.dart';
import 'package:notion_app/domain/repositories/journal_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final journalRepositoryProvider = Provider<JournalRepository>((ref) {
  return JournalRepositoryImpl(ref.watch(appDatabaseProvider));
});

final journalBooksProvider = StreamProvider<List<JournalBook>>((ref) {
  return ref.watch(journalRepositoryProvider).watchBooks();
});
