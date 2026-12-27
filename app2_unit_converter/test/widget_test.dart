import 'package:app2_unit_converter/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> openCgpaTab(WidgetTester tester) async {
  await tester.pumpWidget(const UnitConverterApp());
  await tester.tap(find.text('CGPA'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('converts as the user types', (tester) async {
    await tester.pumpWidget(const UnitConverterApp());
    expect(find.text('100 cm'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '2.5');
    await tester.pump();
    expect(find.text('250 cm'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump();
    expect(find.text('Enter a valid number'), findsOneWidget);
  });

  testWidgets('adds and removes a course', (tester) async {
    await openCgpaTab(tester);
    await tester.enterText(find.byType(TextFormField).at(0), 'csc 307');
    await tester.enterText(find.byType(TextFormField).at(1), '3');
    await tester.tap(find.text('Add course'));
    await tester.pumpAndSettle();
    expect(find.text('CSC 307'), findsOneWidget);
    expect(find.text('5.00'), findsOneWidget);

    final remove = find.byIcon(Icons.delete_outline);
    await tester.ensureVisible(remove);
    await tester.pumpAndSettle();
    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(find.text('CSC 307'), findsNothing);
    expect(find.text('0.00'), findsOneWidget);
  });

  testWidgets('rejects an empty form', (tester) async {
    await openCgpaTab(tester);
    await tester.tap(find.text('Add course'));
    await tester.pump();
    expect(find.text('Enter a course'), findsOneWidget);
    expect(find.text('Enter units'), findsOneWidget);
  });

  testWidgets('does not overflow on a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await openCgpaTab(tester);
    expect(tester.takeException(), isNull);
  });
}
