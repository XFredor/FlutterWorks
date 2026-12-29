import 'package:auto_route/auto_route.dart';
import 'package:homework10/data/local/pref.dart';
import 'package:homework10/router/app_router.gr.dart';

class OnBoardGuard extends AutoRouteGuard {
  final Pref _pref = Pref();

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    await _pref.init();
    if (_pref.getOnBoard()) {
      resolver.next(true);
    } else {
      router.replaceAll([const OnBoardRoute()]);
    }
  }
}
