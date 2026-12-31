import 'package:copywise/src/providers/copywise_controller.dart';
import 'package:copywise/src/screens/auth_screen.dart';
import 'package:copywise/src/screens/quiz_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('AuthScreen validates email/password and toggles password visibility',
      (tester) async {
    final controller = CopyWiseController();
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(
        home: AuthScreen(controller: controller),
      ),
    );
    await tester.pumpAndSettle();

    // Trigger validation on empty form submit
    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter a password'), findsOneWidget);

    // Show/hide password toggle works
    expect(find.byTooltip('Show password'), findsOneWidget);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hide password'), findsOneWidget);

    // Guest button is present
    expect(find.text('Continue as guest'), findsOneWidget);
  });

  testWidgets('QuizScreen filters MCQ/Scenario, shows explanation, and reviews missed',
      (tester) async {
    final controller = CopyWiseController();
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: QuizScreen(controller: controller),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify filter chips render
    expect(find.text('MCQ'), findsWidgets);
    expect(find.text('Scenario'), findsOneWidget);
    expect(find.textContaining('Review missed ('), findsOneWidget);

    // Tap a wrong answer for Q1 ("[name]" instead of "{{name}}")
    await tester.tap(find.text('[name]'));
    await tester.pumpAndSettle();

    // Instant explanation appears and missed count increments to 1
    expect(
      find.text(
        'Double curly braces like {{name}} are automatically detected when copying.',
      ),
      findsOneWidget,
    );
    expect(find.text('Review missed (1)'), findsOneWidget);

    // Toggle Review missed mode
    await tester.tap(find.text('Review missed (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1'), findsOneWidget);
    expect(find.text('Question 2'), findsNothing);
  });
}
