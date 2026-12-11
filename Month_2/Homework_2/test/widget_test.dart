import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:homework9/main.dart';

void main() {
  testWidgets('Список заметок и переход на детальный экран',
      (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Заметки'), findsOneWidget);
    expect(find.text('Купить продукты'), findsOneWidget);

    await tester.tap(find.text('Купить продукты'));
    await tester.pumpAndSettle();

    expect(find.text('Закрепить'), findsOneWidget);
    expect(find.byIcon(Icons.push_pin_outlined), findsOneWidget);

    await tester.tap(find.text('Закрепить'));
    await tester.pump();

    expect(find.text('Закреплена'), findsOneWidget);
    expect(find.byIcon(Icons.push_pin), findsOneWidget);
  });
}
