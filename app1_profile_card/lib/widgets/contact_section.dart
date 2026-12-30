import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import 'info_section.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return InfoSection(
      title: 'Contact',
      child: Column(
        children: [
          _tile(Icons.email_outlined, 'Email', student.email),
          _tile(Icons.phone_outlined, 'Phone', student.phone),
          _tile(Icons.code, 'GitHub', student.github),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String label, String value) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon),
    title: Text(label),
    subtitle: Text(value),
  );
}
