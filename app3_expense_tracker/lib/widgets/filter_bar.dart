import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
    required this.type,
    required this.category,
    required this.onTypeChanged,
    required this.onCategoryChanged,
  });

  final TransactionType? type;
  final Category? category;
  final ValueChanged<TransactionType?> onTypeChanged;
  final ValueChanged<Category?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          children: [
            _typeChip('All', null),
            for (final option in TransactionType.values)
              _typeChip(option.label, option),
          ],
        ),
        const SizedBox(height: 8),
        DropdownButton<Category?>(
          value: category,
          isExpanded: true,
          items: [
            const DropdownMenuItem(value: null, child: Text('All categories')),
            for (final option in Category.values)
              DropdownMenuItem(value: option, child: Text(option.label)),
          ],
          onChanged: onCategoryChanged,
        ),
      ],
    );
  }

  Widget _typeChip(String label, TransactionType? option) => ChoiceChip(
    label: Text(label),
    selected: type == option,
    onSelected: (_) => onTypeChanged(option),
  );
}
