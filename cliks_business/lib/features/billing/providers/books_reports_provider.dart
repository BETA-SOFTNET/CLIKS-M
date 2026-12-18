import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/books_reports_repository.dart';
import 'income_api_provider.dart';

final booksReportsRepositoryProvider = Provider<BooksReportsRepository>((ref) {
  return const BooksReportsRepository();
});

/// Aggregated Books financial reports provider scoped to the active account.
final booksReportsProvider = FutureProvider.autoDispose<BooksReportsData>((
  ref,
) async {
  final accountKey = ref.watch(incomeAccountKeyProvider);
  if (accountKey == null || accountKey.trim().isEmpty) {
    return const BooksReportsData.empty();
  }
  final repo = ref.watch(booksReportsRepositoryProvider);
  return repo.fetchAll(accountKey: accountKey);
});
