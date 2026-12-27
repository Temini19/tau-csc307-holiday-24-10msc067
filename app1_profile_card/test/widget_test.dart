import 'package:app1_profile_card/data/student_data.dart';
import 'package:app1_profile_card/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows the student details', (tester) async {
    await tester.pumpWidget(const ProfileCardApp());
    expect(find.text(student.fullName), findsOneWidget);
    expect(find.text(student.matricNumber), findsOneWidget);
    expect(find.text(student.email), findsOneWidget);
  });

  testWidgets('switch changes between light and dark mode', (tester) async {
    await tester.pumpWidget(const ProfileCardApp());
    Brightness brightness() =>
        Theme.of(tester.element(find.byType(Scaffold))).brightness;

    expect(brightness(), Brightness.light);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.dark);
  });

  for (final size in const [Size(320, 568), Size(568, 320), Size(1200, 800)]) {
    testWidgets('does not overflow at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const ProfileCardApp());
      expect(tester.takeException(), isNull);
    });
  }
}
