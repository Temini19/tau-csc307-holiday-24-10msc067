import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/calculations.dart';
import '../widgets/filter_bar.dart';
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
  TransactionType? _typeFilter;
  Category? _categoryFilter;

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
    final visible = filterTransactions(
      _transactions,
      type: _typeFilter,
      category: _categoryFilter,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              itemCount: visible.isEmpty ? 2 : visible.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) return _buildHeader();
                if (visible.isEmpty) return _buildEmptyMessage();
                final transaction = visible[index - 1];
                return TransactionTile(
                  key: ValueKey(transaction.id),
                  transaction: transaction,
                  onDelete: () => _delete(transaction),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SummaryCard(
          income: totalFor(_transactions, TransactionType.income),
          expenses: totalFor(_transactions, TransactionType.expense),
        ),
        const SizedBox(height: 16),
        FilterBar(
          type: _typeFilter,
          category: _categoryFilter,
          onTypeChanged: (type) => setState(() => _typeFilter = type),
          onCategoryChanged: (category) =>
              setState(() => _categoryFilter = category),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildEmptyMessage() {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        _transactions.isEmpty
            ? 'No transactions yet. Tap Add to record one.'
            : 'No transactions match these filters.',
        textAlign: TextAlign.center,
      ),
    );
  }
}
