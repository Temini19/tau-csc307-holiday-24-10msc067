import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/calculations.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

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

  void _delete(Transaction transaction) {
    setState(() => _transactions.remove(transaction));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('${transaction.title} deleted'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => setState(() => _transactions.add(transaction)),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final visible = filterTransactions(_transactions);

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
            const SizedBox(height: 16),
            if (visible.isEmpty)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'No transactions yet.',
                  textAlign: TextAlign.center,
                ),
              ),
            for (final transaction in visible)
              TransactionTile(
                key: ValueKey(transaction.id),
                transaction: transaction,
                onDelete: () => _delete(transaction),
              ),
          ],
        ),
      ),
    );
  }
}