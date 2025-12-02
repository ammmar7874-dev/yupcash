import 'package:flutter/material.dart';
import 'package:yupcash/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YupCash',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily:
            'Roboto', // Using default, but good to be explicit if we added fonts
      ),
      home: const OnboardingScreen(),
    );
  }
}
