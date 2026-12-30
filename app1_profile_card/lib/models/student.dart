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
    required this.university,
    required this.faculty,
    required this.session,
    required this.skills,
    required this.hobbies,
  });

  final String fullName;
  final String matricNumber;
  final String department;
  final String level;
  final String bio;
  final String email;
  final String phone;
  final String github;
  final String university;
  final String faculty;
  final String session;
  final List<String> skills;
  final List<String> hobbies;

  /// First letters of the first two names, e.g. "Ada Obi" -> "AO".
  String get initials => fullName
      .split(' ')
      .where((name) => name.isNotEmpty)
      .take(2)
      .map((name) => name[0].toUpperCase())
      .join();
}
