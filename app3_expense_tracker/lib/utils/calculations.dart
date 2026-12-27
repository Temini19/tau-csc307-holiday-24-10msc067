import '../models/transaction.dart';

double totalFor(List<Transaction> transactions, TransactionType type) =>
    transactions
        .where((item) => item.type == type)
        .fold(0, (sum, item) => sum + item.amount);