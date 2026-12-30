import 'package:material_ui/material_ui.dart';

enum TransactionType {
  income('Income'),
  expense('Expense');

  const TransactionType(this.label);

  final String label;
}

enum Category {
  food('Food', Icons.restaurant),
  transport('Transport', Icons.directions_bus),
  data('Data', Icons.wifi),
  allowance('Allowance', Icons.payments),
  other('Other', Icons.category);

  const Category(this.label, this.icon);

  final String label;
  final IconData icon;
}

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final Category category;
  final DateTime date;
}
