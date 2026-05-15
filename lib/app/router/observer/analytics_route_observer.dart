import 'package:flutter_clean_architecture/app/router/observer/app_route_observer.dart';

class AnalyticsRouteObserver implements AppRouteObserver {
  @override
  void onRouteChanged(String routeName) {
    print('📊 Analytics: $routeName');

    // analytics.logScreenView(...)
  }
}
