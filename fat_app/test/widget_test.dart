import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fat_app/presentation/screens/home/home_screen.dart';

void main() {
  testWidgets('HomeScreen loads without crashing', (WidgetTester tester) async {
    // Test direct du HomeScreen sans les timers du SplashScreen
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    // Verify that the home screen loads
    expect(find.text('FAUSTIN ARCHANGE TOUADÉRA'), findsOneWidget);
    expect(find.text('Vous souhaite la bienvenue'), findsOneWidget);
  });
}
