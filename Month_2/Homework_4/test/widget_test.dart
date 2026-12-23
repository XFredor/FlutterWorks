import 'package:flutter_test/flutter_test.dart';
import 'package:homework10/app/application.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('онбординг показывается только один раз', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(Application(key: UniqueKey()));
    await tester.pumpAndSettle();
    expect(find.text('Все задачи в одном месте'), findsOneWidget);

    await tester.tap(find.text('Пропустить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Начать'));
    await tester.pumpAndSettle();
    expect(find.text('Мои задачи'), findsOneWidget);

    await tester.pumpWidget(Application(key: UniqueKey()));
    await tester.pumpAndSettle();
    expect(find.text('Мои задачи'), findsOneWidget);
    expect(find.text('Далее'), findsNothing);
  });

  testWidgets('создание и удаление задачи', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(Application());
    await tester.pumpAndSettle();

    expect(find.text('Все задачи в одном месте'), findsOneWidget);
    await tester.tap(find.text('Далее'));
    await tester.pumpAndSettle();
    expect(find.text('Отмечайте выполненное'), findsOneWidget);
    await tester.tap(find.text('Далее'));
    await tester.pumpAndSettle();
    expect(find.text('Пропустить').hitTestable(), findsNothing);
    await tester.tap(find.text('Начать'));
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
