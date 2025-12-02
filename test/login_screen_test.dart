import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yupcash/login_screen.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    // Verify text
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Sign in to continue'), findsOneWidget);
    expect(find.text('Sign in with Google'), findsOneWidget);

    // Verify Google logo is present (by checking for Image widget)
    expect(find.byType(Image), findsOneWidget);
  });
}
