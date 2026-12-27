String formatMoney(double amount) {
  final digits = amount.abs().toStringAsFixed(2);
  final grouped = digits.replaceAllMapped(
    RegExp(r'\d(?=(\d{3})+\.)'),
        (match) => '${match[0]},',
  );
  return '${amount < 0 ? '-' : ''}₦$grouped';
}

String formatDate(DateTime date) {
  String twoDigits(int number) => number.toString().padLeft(2, '0');
  return '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year}';
}