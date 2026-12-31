import 'package:copywise/src/app.dart';
import 'package:copywise/src/providers/copywise_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('CopyWise renders 5 bottom tabs, top search bar, and disclaimer',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = CopyWiseController();
    await controller.load();

    await tester.pumpWidget(CopyWiseApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('CopyWise'), findsOneWidget);
    expect(find.text('Welcome back,'), findsOneWidget);
    expect(find.text('Copyright course progress'), findsOneWidget);
    expect(find.text('Chapters completed'), findsOneWidget);
    expect(find.text('Avg quiz score'), findsOneWidget);
    expect(find.text('Daily study streak'), findsOneWidget);
    expect(find.text('Saved bookmarks'), findsOneWidget);
    expect(find.text('Resume lesson'), findsOneWidget);
    expect(find.text('Quick 5-Q quiz'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Citation help'), findsOneWidget);
    expect(find.text('Study insights'), findsOneWidget);
    expect(find.text('Last read chapter'), findsOneWidget);
    expect(find.text('Top missed quiz concept'), findsOneWidget);
    expect(find.text('Search snippets, lessons, or bookmarks...'), findsOneWidget);
    expect(find.text('Educational use only, not legal advice.'), findsOneWidget);

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Text size'), findsOneWidget);
    expect(find.text('Disclaimer'), findsOneWidget);
  });
}
