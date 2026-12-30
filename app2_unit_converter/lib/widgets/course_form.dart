import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../utils/validators.dart';

class CourseForm extends StatefulWidget {
  const CourseForm({super.key, required this.onAdd});

  final ValueChanged<Course> onAdd;

  @override
  State<CourseForm> createState() => _CourseFormState();
}

class _CourseFormState extends State<CourseForm> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _unitsController = TextEditingController();
  Grade _grade = Grade.a;

  @override
  void dispose() {
    _codeController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onAdd(
      Course(
        code: _codeController.text.trim().toUpperCase(),
        units: int.parse(_unitsController.text.trim()),
        grade: _grade,
      ),
    );
    _codeController.clear();
    _unitsController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _codeController,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(
              labelText: 'Course code',
              hintText: 'e.g. CSC 307',
              border: OutlineInputBorder(),
            ),
            validator: validateCourseCode,
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _unitsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Credit units',
                    border: OutlineInputBorder(),
                  ),
                  validator: validateCreditUnits,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<Grade>(
                  initialValue: _grade,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Grade',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final grade in Grade.values)
                      DropdownMenuItem(
                        value: grade,
                        child: Text('${grade.label} (${grade.points})'),
                      ),
                  ],
                  onChanged: (grade) => _grade = grade ?? _grade,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _submit,
            icon: const Icon(Icons.add),
            label: const Text('Add course'),
          ),
        ],
      ),
    );
  }
}
