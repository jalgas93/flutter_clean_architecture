import 'package:flutter_clean_architecture/app/platform_type/app_platform.dart';

/// Метод для поставки вида платформы. Реализация для неподдерживаемой платформы
AppPlatform providePlatform() {
  throw StateError('Platform not supported');
}
