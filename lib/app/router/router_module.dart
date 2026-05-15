import 'package:flutter_clean_architecture/app/router/app_router.dart';
import 'package:flutter_clean_architecture/app/router/guards/auth_guard.dart';
import 'package:flutter_clean_architecture/app/router/guards/init_guard.dart';
import 'package:flutter_clean_architecture/app/router/observer/router_logging_observer.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

/// Модуль, формирующий сущности для роутинга
@module
abstract class RouterModule {
  @singleton
  AppRouter appRouter(
      AuthGuard authGuard,
      InitGuard initGuard,
      ) {
    return AppRouter(
      authGuard: authGuard,
      initGuard: initGuard,
    );
  }

  // @singleton
  // AuthGuard authGuard(UserRepository userRepository) => AuthGuard(isAuthorized: userRepository.isAuthorized);

  // @singleton
  // InitGuard initGuard(StartupRepository startupRepository) => InitGuard(isInited: startupRepository.isInited);

  @injectable
  RouterLoggingObserver routerLoggingObserver(
      Logger logger,
      AppRouter appRouter,
      ) {
    return RouterLoggingObserver(
      logger: logger,
      appRouter: appRouter,
    );
  }
}