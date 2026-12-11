import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/widgets.dart' as _i4;
import 'package:homework9/models/note.dart' as _i5;
import 'package:homework9/pages/home_page.dart' as _i1;
import 'package:homework9/pages/note_detail_page.dart' as _i2;

class HomeRoute extends _i3.PageRouteInfo<void> {
  const HomeRoute({List<_i3.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomePage();
    },
  );
}

class NoteDetailRoute extends _i3.PageRouteInfo<NoteDetailRouteArgs> {
  NoteDetailRoute({
    _i4.Key? key,
    required _i5.Note note,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         NoteDetailRoute.name,
         args: NoteDetailRouteArgs(key: key, note: note),
         initialChildren: children,
       );

  static const String name = 'NoteDetailRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoteDetailRouteArgs>();
      return _i2.NoteDetailPage(key: args.key, note: args.note);
    },
  );
}

class NoteDetailRouteArgs {
  const NoteDetailRouteArgs({this.key, required this.note});

  final _i4.Key? key;

  final _i5.Note note;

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
