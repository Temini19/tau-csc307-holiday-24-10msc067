import 'package:material_ui/material_ui.dart';
import 'data/student_data.dart';
import 'widgets/id_card.dart';
import 'widgets/contact_section.dart';
import 'widgets/info_section.dart';

void main() => runApp(const ProfileCardApp());

class ProfileC

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Student Digital ID')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const IdCard(student: student),
              const SizedBox(height: 16),
              InfoSection(title: 'About me', child: Text(student.bio)),
              const SizedBox(height: 16),
              const ContactSection(student: student),
            ],
          ),
        ),
      ),
    );
  }
}