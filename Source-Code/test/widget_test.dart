import 'package:copywise/src/app.dart';
import 'package:copywise/src/providers/copywise_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('CopyWise shell renders navigation destinations', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = CopyWiseController();
    await controller.load();

    await tester.pumpWidget(CopyWiseApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('CopyWise'), findsOneWidget);
    expect(find.text('Educational use only, not legal advice.'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Text size'), findsOneWidget);
    expect(find.text('Disclaimer'), findsOneWidget);
    expect(find.text('Educational use only, not legal advice.'), findsOneWidget);
  });
}
