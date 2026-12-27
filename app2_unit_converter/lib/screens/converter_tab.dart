import 'package:material_ui/material_ui.dart';

import '../models/unit_category.dart';
import '../utils/unit_conversion.dart';
import '../utils/validators.dart';
import '../widgets/centered_list.dart';
import '../widgets/result_card.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _controller = TextEditingController(text: '1');
  UnitCategory _category = UnitCategory.length;
  late Unit _from = _category.units[0];
  late Unit _to = _category.units[1];

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeCategory(UnitCategory category) {
    setState(() {
      _category = category;
      _from = category.units[0];
      _to = category.units[1];
    });
  }

  void _swapUnits() {
    setState(() {
      final oldFrom = _from;
      _from = _to;
      _to = oldFrom;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final error = validateMeasurement(_controller.text, _category);
    final result = error == null
        ? formatNumber(convertUnit(double.parse(_controller.text), _from, _to))
        : null;

    return CenteredList(
      children: [
        SegmentedButton<UnitCategory>(
          showSelectedIcon: false,
          segments: [
            for (final category in UnitCategory.values)
              ButtonSegment(value: category, label: Text(category.label)),
          ],
          selected: {_category},
          onSelectionChanged: (selection) => _changeCategory(selection.first),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: InputDecoration(
            labelText: 'Value',
            suffixText: _from.symbol,
            errorText: error,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        _unitDropdown('From', _from, (unit) => setState(() => _from = unit)),
        Center(
          child: IconButton(
            onPressed: _swapUnits,
            icon: const Icon(Icons.swap_vert),
            tooltip: 'Swap units',
          ),
        ),
        _unitDropdown('To', _to, (unit) => setState(() => _to = unit)),
        const SizedBox(height: 24),
        ResultCard(
          label: 'Result',
          value: result == null ? '—' : '$result ${_to.symbol}',
        ),
      ],
    );
  }

  Widget _unitDropdown(
      String label,
      Unit selected,
      ValueChanged<Unit> onChanged,
      ) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Unit>(
          value: selected,
          isExpanded: true,
          items: [
            for (final unit in _category.units)
              DropdownMenuItem(
                value: unit,
                child: Text('${unit.name} (${unit.symbol})'),
              ),
          ],
          onChanged: (unit) {
            if (unit != null) onChanged(unit);
          },
        ),
      ),
    );
  }
}