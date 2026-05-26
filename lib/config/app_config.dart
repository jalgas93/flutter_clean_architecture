import 'package:flutter_clean_architecture/app/app_environment.dart';
import 'package:flutter_clean_architecture/core/network/base_urls.dart';

abstract final class AppConfig {
  const AppConfig._();

  // ================= APP =================

  static const String appName = 'Flutter Clean Architecture';

  static const Duration connectTimeout = Duration(seconds: 30);

  static const Duration receiveTimeout = Duration(seconds: 30);

  static const Duration sendTimeout = Duration(seconds: 30);

  static const int paginationLimit = 20;

  static const bool enableAnalytics = true;

  static const Duration splashDelay = Duration(seconds: 2);

  // ================= ENV =================

  static String apiBaseUrl(AppEnvironment env) {
    switch (env.buildType) {
      case BuildType.debug:
        return BaseUrls.dev;

      case BuildType.release:
        return BaseUrls.prod;
    }
  }
}
