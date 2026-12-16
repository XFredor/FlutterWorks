import 'package:flutter_test/flutter_test.dart';
import 'package:homework10/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('создание и удаление задачи', (tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Мои задачи'), findsOneWidget);
    expect(find.text('Пока нет задач'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Новая задача'), findsOneWidget);

    await tester.tap(find.text('Добавить'));
    await tester.pumpAndSettle();
    expect(find.text('Новая задача'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Купить продукты');
    await tester.enterText(find.byType(TextField).at(1), 'Молоко и хлеб');
    await tester.pump();
    await tester.tap(find.text('Добавить'));
    await tester.pumpAndSettle();

    expect(find.text('Купить продукты'), findsOneWidget);
    expect(find.text('Молоко и хлеб'), findsOneWidget);
    expect(find.text('1 задача'), findsOneWidget);

    await tester.longPress(find.text('Купить продукты'));
    await tester.pumpAndSettle();
    expect(find.text('Удалить задачу?'), findsOneWidget);
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(find.text('Купить продукты'), findsOneWidget);

    await tester.longPress(find.text('Купить продукты'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    expect(find.text('Купить продукты'), findsNothing);
    expect(find.text('Пока нет задач'), findsOneWidget);
  });
}
