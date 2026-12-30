String formatTimestamp(DateTime time) {
  String twoDigits(int number) => number.toString().padLeft(2, '0');
  return '${twoDigits(time.day)}/${twoDigits(time.month)}/${time.year} '
      '${twoDigits(time.hour)}:${twoDigits(time.minute)}';
}
