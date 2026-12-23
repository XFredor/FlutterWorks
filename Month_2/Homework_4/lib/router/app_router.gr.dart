// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i4;
import 'package:homework10/ui/create_todo/create_todo_page.dart' as _i1;
import 'package:homework10/ui/main/main_page.dart' as _i2;
import 'package:homework10/ui/on_board/on_board_page.dart' as _i3;

/// generated route for
/// [_i1.CreateTodoPage]
class CreateTodoRoute extends _i4.PageRouteInfo<void> {
  const CreateTodoRoute({List<_i4.PageRouteInfo>? children})
    : super(CreateTodoRoute.name, initialChildren: children);

  static const String name = 'CreateTodoRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i1.CreateTodoPage();
    },
  );
}

/// generated route for
/// [_i2.MainPage]
class MainRoute extends _i4.PageRouteInfo<void> {
  const MainRoute({List<_i4.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i2.MainPage();
    },
  );
}

/// generated route for
/// [_i3.OnBoardPage]
class OnBoardRoute extends _i4.PageRouteInfo<void> {
  const OnBoardRoute({List<_i4.PageRouteInfo>? children})
    : super(OnBoardRoute.name, initialChildren: children);

  static const String name = 'OnBoardRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i3.OnBoardPage();
    },
  );
}
