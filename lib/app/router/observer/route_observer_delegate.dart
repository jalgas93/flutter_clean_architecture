
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/app/router/observer/app_route_observer.dart';

class RouteObserverDelegate extends AutoRouterObserver {
  final List<AppRouteObserver> observers;

  RouteObserverDelegate({
    required this.observers,
  });

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);

    _notify(route);
  }

  @override
  void didReplace({
    Route? newRoute,
    Route? oldRoute,
  }) {
    super.didReplace(
      newRoute: newRoute,
      oldRoute: oldRoute,
    );

    if (newRoute != null) {
      _notify(newRoute);
    }
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);

    if (previousRoute != null) {
      _notify(previousRoute);
    }
  }

  void _notify(Route route) {
    final routeName = _extractRouteName(route);

    if (routeName == null) {
      return;
    }

    for (final observer in observers) {
      observer.onRouteChanged(routeName);
    }
  }

  String? _extractRouteName(Route route) {
    final settings = route.settings;

    if (settings.name != null) {
      return settings.name;
    }

    if (settings is AutoRoutePage) {
      return settings.routeData.name;
    }

    return null;
  }
}

//navigatorObservers: () => [
//   RouteObserverDelegate(
//     observers: [
//       AnalyticsRouteObserver(),
//       LoggingRouteObserver(),
//     ],
//   ),
// ],
