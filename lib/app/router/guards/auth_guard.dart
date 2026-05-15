import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';

typedef IsAuthorized = bool Function();

@singleton
class AuthGuard extends AutoRouteGuard {
  final IsAuthorized isAuthorized;

  AuthGuard({required this.isAuthorized});

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (isAuthorized()) {
      resolver.next(true);
    } else {
     // router.replace(const LoginRoute());
    }
  }
}
