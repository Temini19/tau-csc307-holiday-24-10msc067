import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../widgets/contact_section.dart';
import '../widgets/id_card.dart';
import '../widgets/info_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.student,
    required this.isDark,
    required this.onThemeChanged,
  });

  final Student student;
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  /// Screens at least this wide show the card beside the details.
  static const double _wideBreakpoint = 720;

  @override
  Widget build(BuildContext context) {
    final card = IdCard(student: student);
    final details = Column(
      children: [
        InfoSection(title: 'About me', child: Text(student.bio)),
        const SizedBox(height: 16),
        InfoSection(title: 'Skills', child: _chips(student.skills)),
        const SizedBox(height: 16),
        InfoSection(title: 'Hobbies', child: _chips(student.hobbies)),
        const SizedBox(height: 16),
        ContactSection(student: student),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Digital ID'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          Switch(value: isDark, onChanged: onThemeChanged),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= _wideBreakpoint;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 960 : 480),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: card),
                            const SizedBox(width: 16),
                            Expanded(child: details),
                          ],
                        )
                      : Column(
                          children: [card, const SizedBox(height: 16), details],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _chips(List<String> items) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [for (final item in items) Chip(label: Text(item))],
  );
}
