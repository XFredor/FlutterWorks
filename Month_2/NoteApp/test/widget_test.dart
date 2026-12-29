import 'package:flutter_test/flutter_test.dart';
import 'package:homework10/app/application.dart';
import 'package:homework10/ui/on_board/widget/page_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future.delayed(const Duration(milliseconds: 40)),
    );
    await tester.pumpAndSettle();
  }
}

void main() {
  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
    await deleteDatabase('notes.db');
  });

  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('онбординг показывается только один раз', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(Application(key: UniqueKey()));
    await settle(tester);
    expect(find.text('Все задачи в одном месте'), findsOneWidget);

    await tester.tap(find.text('Пропустить'));
    await settle(tester);
    await tester.tap(find.text('Начать'));
    await settle(tester);
    expect(find.text('Мои задачи'), findsOneWidget);

    await tester.pumpWidget(Application(key: UniqueKey()));
    await settle(tester);
    expect(find.text('Мои задачи'), findsOneWidget);
    expect(find.text('Далее'), findsNothing);
  });

  testWidgets('задача сохраняется, изменяется и удаляется из базы', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(Application());
    await settle(tester);

    expect(find.text('Все задачи в одном месте'), findsOneWidget);
    await tester.tap(find.text('Далее'));
    await settle(tester);
    expect(find.text('Отмечайте выполненное'), findsOneWidget);
    expect(
      tester.widget<PageIndicator>(find.byType(PageIndicator)).currentIndex,
      1,
    );
    await tester.tap(find.text('Далее'));
    await settle(tester);
    expect(find.text('Пропустить').hitTestable(), findsNothing);
    await tester.tap(find.text('Начать'));
    await settle(tester);

    expect(find.text('Мои задачи'), findsOneWidget);
    expect(find.text('Пока нет задач'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await settle(tester);
    expect(find.text('Новая задача'), findsOneWidget);

    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    expect(find.text('Новая задача'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Купить продукты');
    await tester.enterText(find.byType(TextField).at(1), 'Молоко и хлеб');
    await tester.pump();
    await tester.tap(find.text('Сохранить'));
    await settle(tester);

    expect(find.text('Купить продукты'), findsOneWidget);
    expect(find.text('Молоко и хлеб'), findsOneWidget);
    expect(find.text('1 задача'), findsOneWidget);

    await tester.pumpWidget(Application(key: UniqueKey()));
    await settle(tester);
    expect(find.text('Купить продукты'), findsOneWidget);
    expect(find.text('1 задача'), findsOneWidget);

    await tester.longPress(find.text('Купить продукты'));
    await settle(tester);
    expect(find.text('Изменить задачу'), findsOneWidget);
    expect(find.text('Купить продукты'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(0), 'Купить фрукты');
    await tester.pump();
    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    expect(find.text('Купить продукты'), findsNothing);
    expect(find.text('Купить фрукты'), findsOneWidget);
    expect(find.text('1 задача'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await settle(tester);
    await tester.enterText(find.byType(TextField).at(0), 'Вторая');
    await tester.pump();
    await tester.tap(find.text('Сохранить'));
    await settle(tester);
    expect(
      tester.getTopLeft(find.text('Вторая')).dy,
      lessThan(tester.getTopLeft(find.text('Купить фрукты')).dy),
    );

    await tester.tap(find.text('Купить фрукты'));
    await settle(tester);
    expect(find.text('Задача'), findsOneWidget);
    await tester.tap(find.text('Удалить'));
    await settle(tester);
    expect(find.text('Удалить задачу?'), findsOneWidget);
    await tester.tap(find.text('Нет'));
    await settle(tester);
    expect(find.text('Задача'), findsOneWidget);
    await tester.tap(find.text('Удалить'));
    await settle(tester);
    await tester.tap(find.text('Да'));
    await settle(tester);
    expect(find.text('Купить фрукты'), findsNothing);
    expect(find.text('Вторая'), findsOneWidget);

    await tester.pumpWidget(Application(key: UniqueKey()));
    await settle(tester);
    expect(find.text('Мои задачи'), findsOneWidget);
    expect(find.text('Купить фрукты'), findsNothing);
    expect(find.text('Вторая'), findsOneWidget);
  });

  testWidgets('при ошибке базы приложение не падает', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'on_board_key': true});
    databaseFactoryOrNull = null;
    addTearDown(() => databaseFactory = databaseFactoryFfiNoIsolate);

    await tester.pumpWidget(Application());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Не удалось загрузить задачи'), findsOneWidget);
    await settle(tester);

    await tester.tap(find.byIcon(Icons.add));
    await settle(tester);
    await tester.enterText(find.byType(TextField).at(0), 'Тест');
    await tester.pump();
    await tester.tap(find.text('Сохранить'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Не удалось сохранить задачу'), findsOneWidget);
    expect(find.text('Новая задача'), findsOneWidget);
  });
}
