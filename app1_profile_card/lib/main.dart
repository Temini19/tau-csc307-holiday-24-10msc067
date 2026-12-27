import 'package:material_ui/material_ui.dart';
import 'data/student_data.dart';

void main() => runApp(const ProfileCardApp());

class ProfileC

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Student Digital ID')),
        body: Center(child: Text(student.fullName)),
      ),
    );
  }
}