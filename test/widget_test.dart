import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ims/app/router/app_router.dart';

void main() {
  testWidgets('App navigation flow test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: Consumer(
          builder: (context, ref, child) {
            final router = ref.watch(appRouterProvider);
            return MaterialApp.router(routerConfig: router);
          },
        ),
      ),
    );

    // Initial is SplashPage
    expect(find.text('Codeinfinity'), findsOneWidget);
    expect(find.text('1.0.0'), findsOneWidget);

    // Pump and settle for 5 seconds to transition to LoginPage via GoRouter
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text('Login'), findsOneWidget);
  });
}
