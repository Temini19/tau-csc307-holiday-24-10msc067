import '../models/transaction.dart';

double totalFor(List<Transaction> transactions, TransactionType type) =>
    transactions
        .where((item) => item.type == type)
        .fold(0, (sum, item) => sum + item.amount);

List<Transaction> filterTransactions(
    List<Transaction> transactions, {
      TransactionType? type,
      Category? category,
    }) {
  return transactions
      .where((item) => type == null || item.type == type)
      .where((item) => category == null || item.category == category)
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));
}