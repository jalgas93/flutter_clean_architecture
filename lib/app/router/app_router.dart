import 'package:auto_route/auto_route.dart';
import 'package:flutter_clean_architecture/app/router/guards/auth_guard.dart';
import 'package:flutter_clean_architecture/app/router/guards/init_guard.dart';

export 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  final AuthGuard authGuard;
  final InitGuard initGuard;

  AppRouter({
    required this.authGuard,
    required this.initGuard,
  });

  @override
  RouteType get defaultRouteType =>
      const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    // AutoRoute(
    //   path: '/',
    //   page: SplashRoute.page,
    // ),
    //
    // AutoRoute(
    //   path: '/main',
    //   page: MainRoute.page,
    //   initial: true,
    //   guards: [
    //     authGuard,
    //     initGuard,
    //   ],
    // ),
    //
    // AutoRoute(
    //   path: '/login',
    //   page: LoginRoute.page,
    //   guards: [
    //     initGuard,
    //   ],
    // ),
    //
    // AutoRoute(
    //   path: '*',
    //   page: NotFoundRoute.page,
    // ),
  ];
}