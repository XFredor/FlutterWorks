import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:homework8/pages/login/login_page.dart';

void main() {
  testWidgets('Кнопка активируется после заполнения полей', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    final finder = find.byType(InkWell).last;
    expect(tester.widget<InkWell>(finder).onTap, isNull);

    await tester.enterText(find.byType(TextField).first, 'Diazq3w');
    await tester.enterText(find.byType(TextField).last, 'secret123');
    await tester.pump();

    expect(tester.widget<InkWell>(finder).onTap, isNotNull);
  });
}
