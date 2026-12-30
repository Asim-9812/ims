import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ims/app/app.dart';

void main() {
  testWidgets('Application initialization and render test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: ImsApp()));

    expect(find.text('Codeinfinity'), findsOneWidget);
    expect(find.text('1.0.0'), findsOneWidget);

    // Pump and settle to complete the 4-second splash timer -> navigates to Login Page
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text('Login'), findsOneWidget);
  });
}
