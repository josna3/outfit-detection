// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_outfit/main.dart';

void main() {
  testWidgets('Bottom navigation switches between Home, Scan, Closet, and Profile',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Myapp());

    // Starts on Home
    expect(find.text('Good morning, Maya'), findsOneWidget);

    // Tap Scan tab
    await tester.tap(find.text('Scan'));
    await tester.pumpAndSettle();
    expect(find.text('Outfit Scanner'), findsOneWidget);

    // Tap Closet tab
    await tester.tap(find.text('Closet'));
    await tester.pumpAndSettle();
    expect(find.text('MY CLOSET'), findsOneWidget);

    // Tap Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Maya Lin'), findsOneWidget);

    // Tap Home tab
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Maya'), findsOneWidget);
  });
}
