// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i5;
import 'package:homework10/data/models/note_model.dart' as _i7;
import 'package:homework10/ui/create_todo/create_todo_page.dart' as _i1;
import 'package:homework10/ui/main/main_page.dart' as _i2;
import 'package:homework10/ui/note_detail/note_detail_page.dart' as _i3;
import 'package:homework10/ui/on_board/on_board_page.dart' as _i4;
import 'package:material_ui/material_ui.dart' as _i6;

/// generated route for
/// [_i1.CreateTodoPage]
class CreateTodoRoute extends _i5.PageRouteInfo<CreateTodoRouteArgs> {
  CreateTodoRoute({
    _i6.Key? key,
    _i7.NoteModel? note,
    List<_i5.PageRouteInfo>? children,
  }) : super(
         CreateTodoRoute.name,
         args: CreateTodoRouteArgs(key: key, note: note),
         initialChildren: children,
       );

  static const String name = 'CreateTodoRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateTodoRouteArgs>(
        orElse: () => const CreateTodoRouteArgs(),
      );
      return _i1.CreateTodoPage(key: args.key, note: args.note);
    },
  );
}

class CreateTodoRouteArgs {
  const CreateTodoRouteArgs({this.key, this.note});

  final _i6.Key? key;

  final _i7.NoteModel? note;

  @override
  String toString() {
    return 'CreateTodoRouteArgs{key: $key, note: $note}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateTodoRouteArgs) return false;
    return key == other.key && note == other.note;
  }

  @override
  int get hashCode => key.hashCode ^ note.hashCode;
}

/// generated route for
/// [_i2.MainPage]
class MainRoute extends _i5.PageRouteInfo<void> {
  const MainRoute({List<_i5.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i2.MainPage();
    },
  );
}

/// generated route for
/// [_i3.NoteDetailPage]
class NoteDetailRoute extends _i5.PageRouteInfo<NoteDetailRouteArgs> {
  NoteDetailRoute({
    _i6.Key? key,
    required _i7.NoteModel note,
    List<_i5.PageRouteInfo>? children,
  }) : super(
         NoteDetailRoute.name,
         args: NoteDetailRouteArgs(key: key, note: note),
         initialChildren: children,
       );

  static const String name = 'NoteDetailRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoteDetailRouteArgs>();
      return _i3.NoteDetailPage(key: args.key, note: args.note);
    },
  );
}

class NoteDetailRouteArgs {
  const NoteDetailRouteArgs({this.key, required this.note});

  final _i6.Key? key;

  final _i7.NoteModel note;

  @override
  String toString() {
    return 'NoteDetailRouteArgs{key: $key, note: $note}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NoteDetailRouteArgs) return false;
    return key == other.key && note == other.note;
  }

  @override
  int get hashCode => key.hashCode ^ note.hashCode;
}

/// generated route for
/// [_i4.OnBoardPage]
class OnBoardRoute extends _i5.PageRouteInfo<void> {
  const OnBoardRoute({List<_i5.PageRouteInfo>? children})
    : super(OnBoardRoute.name, initialChildren: children);

  static const String name = 'OnBoardRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.OnBoardPage();
    },
  );
}
