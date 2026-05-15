import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';

typedef IsInited = Future<bool> Function();

@singleton
class InitGuard extends AutoRouteGuard {
  final IsInited isInited;

  InitGuard({required this.isInited});

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    final initialized = await isInited();

    if (initialized) {
      resolver.next(true);
    } else {
      //router.replace(const SplashRoute());
    }
  }
}
