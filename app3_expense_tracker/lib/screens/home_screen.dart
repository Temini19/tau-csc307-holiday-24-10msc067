import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/calculations.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _transactions = [];

  Future<void> _openAddScreen() async {
    final added = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (added == null || !mounted) return;
    setState(() => _transactions.add(added));
  }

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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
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
                  'No transactions yet. Tap Add to record one.',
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