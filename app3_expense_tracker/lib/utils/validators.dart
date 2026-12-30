String? validateTitle(String? input) =>
    (input?.trim() ?? '').isEmpty ? 'Enter a title' : null;

String? validateAmount(String? input) {
  final text = input?.trim() ?? '';
  if (text.isEmpty) return 'Enter an amount';
  final amount = double.tryParse(text);
  if (amount == null || !amount.isFinite) return 'Enter a valid number';
  if (amount < 0.01) return 'Amount must be at least 0.01';
  if (amount > 1000000000) return 'Amount is too large';
  return null;
}
