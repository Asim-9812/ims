import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ims/core/widgets/app_button.dart';
import 'package:ims/core/widgets/app_loader.dart';

void main() {
  group('AppButton Widget Tests', () {
    testWidgets('renders button text correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppButton(text: 'Submit', onPressed: () {}),
          ),
        ),
      );

      expect(find.text('Submit'), findsOneWidget);
    });

    testWidgets('shows loading state when isLoading is true', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: AppButton(text: 'Submit', isLoading: true)),
        ),
      );

      expect(find.byType(AppLoader), findsOneWidget);
      expect(find.text('Submit'), findsNothing);
    });
  });
}
