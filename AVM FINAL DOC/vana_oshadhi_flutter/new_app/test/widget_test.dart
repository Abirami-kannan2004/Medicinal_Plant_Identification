// test/widget_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:new_app/main.dart'; // ← matches name: new_app in pubspec.yaml

void main() {
  testWidgets('VanaOshadhi app loads home screen', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const VanaOshadhiApp());
    await tester.pumpAndSettle();

    // App name should appear
    expect(find.text('VanaOshadhi'), findsOneWidget);
  });

  testWidgets('Home screen has Snap a Plant button', (WidgetTester tester) async {
    await tester.pumpWidget(const VanaOshadhiApp());
    await tester.pumpAndSettle();

    // Snap button must exist
    expect(find.text('Snap a Plant'), findsOneWidget);
  });

  testWidgets('Home screen has gallery button', (WidgetTester tester) async {
    await tester.pumpWidget(const VanaOshadhiApp());
    await tester.pumpAndSettle();

    // Gallery button must exist
    expect(find.text('Choose from Gallery'), findsOneWidget);
  });

  testWidgets('Home screen shows all 4 feature cards', (WidgetTester tester) async {
    await tester.pumpWidget(const VanaOshadhiApp());
    await tester.pumpAndSettle();

    expect(find.text('Voice Result'), findsOneWidget);
    expect(find.text('Multilingual'), findsOneWidget);
    expect(find.text('Medicinal Uses'), findsOneWidget);
    expect(find.text('Similar Plants'), findsOneWidget);
  });
}