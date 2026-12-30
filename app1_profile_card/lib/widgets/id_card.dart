import 'package:material_ui/material_ui.dart';

import '../models/student.dart';

/// The coloured card with the avatar, name and academic details.
class IdCard extends StatelessWidget {
  const IdCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: colors.primary,
              child: Text(
                student.initials,
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: colors.onPrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: Text(
                student.fullName,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: colors.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            _DetailRow(label: 'Matric No.', value: student.matricNumber),
            _DetailRow(label: 'University', value: student.university),
            _DetailRow(label: 'Faculty', value: student.faculty),
            _DetailRow(label: 'Department', value: student.department),
            _DetailRow(label: 'Level', value: student.level),
            _DetailRow(label: 'Session', value: student.session),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onPrimaryContainer;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: TextStyle(color: color)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
