import 'package:controlwork2/main.dart';
import 'package:controlwork2/pref.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('При первом запуске показывается 0', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Каждое нажатие увеличивает и сохраняет число', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    for (var i = 1; i <= 3; i++) {
      await tester.tap(find.text('+'));
      await tester.pumpAndSettle();
      expect(find.text('$i'), findsOneWidget);
      expect(await Pref.getCounter(), i);
    }
  });

  testWidgets('После повторного открытия число остаётся', (tester) async {
    SharedPreferences.setMockInitialValues({'counter': 7});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('7'), findsOneWidget);

    await tester.tap(find.text('+'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('8'), findsOneWidget);
  });
}
