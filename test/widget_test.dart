import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:yupcash/main.dart';

void main() {
  testWidgets('Onboarding screen flow test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Set surface size to ensure responsive layout works
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3.0;

    await tester.pumpWidget(const MyApp());
    print('Pumped widget');

    // Page 1
    expect(find.text('Earn Coins'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    print('Page 1 verified');

    // Tap Next
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    print('Tapped Next 1');

    // Page 2
    expect(find.text('Play Games'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    print('Page 2 verified');

    // Tap Next
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    print('Tapped Next 2');

    // Page 3
    expect(find.text('Withdraw Fast'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    print('Page 3 verified');
  });
}
