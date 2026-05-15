import 'package:flutter_clean_architecture/app/router/observer/app_route_observer.dart';

class LoggingRouteObserver implements AppRouteObserver {
  @override
  void onRouteChanged(String routeName) {
    print('🪵 Route changed: $routeName');
  }
}