import 'package:auto_route/auto_route.dart';

import 'package:homework10/router/app_router.gr.dart';
import 'package:homework10/router/on_board_guard.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: MainRoute.page, initial: true, guards: [OnBoardGuard()]),
    AutoRoute(page: OnBoardRoute.page),
    AutoRoute(page: CreateTodoRoute.page),
    AutoRoute(page: NoteDetailRoute.page),
  ];
}
