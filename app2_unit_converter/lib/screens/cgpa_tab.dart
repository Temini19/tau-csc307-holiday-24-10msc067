import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../utils/gpa.dart';
import '../widgets/centered_list.dart';
import '../widgets/course_form.dart';
import '../widgets/result_card.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final List<Course> _courses = [];

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return CenteredList(
      children: [
        ResultCard(
          label: 'CGPA (5.0 scale)',
          value: calculateGpa(_courses).toStringAsFixed(2),
          caption: '${_courses.length} courses, ${totalUnits(_courses)} units',
        ),
        const SizedBox(height: 24),
        CourseForm(onAdd: (course) => setState(() => _courses.add(course))),
        const SizedBox(height: 16),
        if (_courses.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Add your first course to see your CGPA.',
              textAlign: TextAlign.center,
            ),
          ),
        for (final course in _courses)
          Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(course.grade.label)),
              title: Text(course.code),
              subtitle: Text(
                '${course.units} units, ${course.qualityPoints} points',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Remove ${course.code}',
                onPressed: () => setState(() => _courses.remove(course)),
              ),
            ),
          ),
      ],
    );
  }
}
