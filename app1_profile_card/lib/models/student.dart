/// The details shown on the digital ID card.
class Student {
  const Student({
    required this.fullName,
    required this.matricNumber,
    required this.department,
    required this.level,
    required this.bio,
    required this.email,
    required this.phone,
    required this.github,
  });

  final String fullName;
  final String matricNumber;
  final String department;
  final String level;
  final String bio;
  final String email;
  final String phone;
  final String github;

  /// First letters of the first two names, e.g. "Ada Obi" -> "AO".
  String get initials => fullName
      .split(' ')
      .where((name) => name.isNotEmpty)
      .take(2)
      .map((name) => name[0].toUpperCase())
      .join();
}