import 'package:material_ui/material_ui.dart';

import '../utils/formatters.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.income, required this.expenses});

  final double income;
  final double expenses;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _amount('Balance', income - expenses, theme.textTheme.displaySmall),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _amount('Income', income, theme.textTheme.titleMedium),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _amount(
                    'Expenses',
                    expenses,
                    theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _amount(String label, double value, TextStyle? style) => Column(
    children: [
      Text(label),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(formatMoney(value), style: style),
      ),
    ],
  );
}
