import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/calculations.dart';
import '../widgets/summary_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _transactions = [
    Transaction(
      id: '1',
      title: 'Pocket money',
      amount: 10000,
      type: TransactionType.income,
      category: Category.allowance,
      date: DateTime(2026, 12, 25),
    ),
    Transaction(
      id: '2',
      title: 'Lunch',
      amount: 1500,
      type: TransactionType.expense,
      category: Category.food,
      date: DateTime(2026, 12, 26),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SummaryCard(
              income: totalFor(_transactions, TransactionType.income),
              expenses: totalFor(_transactions, TransactionType.expense),
            ),
          ],
        ),
      ),
    );
  }
}