import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yupcash/main_screen.dart';

void main() {
  testWidgets('Main screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: MainScreen()));

    // Verify initial state (Home)
    expect(find.text('Home Screen'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Leaderboard'), findsOneWidget);
    expect(find.text('Wallet'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Tap Leaderboard
    await tester.tap(find.text('Leaderboard'));
    await tester.pump();
    expect(find.text('Leaderboard Screen'), findsOneWidget);

    // Tap Wallet
    await tester.tap(find.text('Wallet'));
    await tester.pump();
    expect(find.text('Wallet Screen'), findsOneWidget);

    // Tap Profile
    await tester.tap(find.text('Profile'));
    await tester.pump();
    expect(find.text('Profile Screen'), findsOneWidget);
  });
}
