import 'package:material_ui/material_ui.dart';
import 'data/student_data.dart';
import 'widgets/id_card.dart';

void main() => runApp(const ProfileCardApp());

class ProfileC

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Student Digital ID')),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: IdCard(student: student),
        ),
      ),
    );
  }
}