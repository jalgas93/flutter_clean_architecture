import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/app/app_environment.dart';
import 'package:flutter_clean_architecture/app/runner.config.dart';
import 'package:flutter_clean_architecture/app/template_app.dart';
import 'package:flutter_clean_architecture/arch/key_value_store_migrator/key_value_store.dart';
import 'package:flutter_clean_architecture/arch/key_value_store_migrator/key_value_store_migrator.dart';
import 'package:flutter_clean_architecture/core/bloc/app_bloc_observer.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

///Метод инициализации GetIt
@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
  ignoreUnregisteredTypes: [AppEnvironment],
)
Future<void> run({required AppEnvironment appEnvironment}) async {
  await initializeFlutterPluginsAndDependencies(appEnvironment: appEnvironment);
  runZonedGuarded(
    () {
      if (kDebugMode) {
        Bloc.observer = GetIt.I<AppBlocObserver>();
      }
      runApp(TemplateApp(appEnvironment: appEnvironment));
    },
    (error, stackTrace) {
      GetIt.I.get<Logger>().e(
        'Critical Error',
        error: error,
        stackTrace: stackTrace,
      );
    },
  );
}

Future<void> initializeFlutterPluginsAndDependencies({
  required AppEnvironment appEnvironment,
}) async {
  //================================= Инициализация Flutter =================================
  // setTargetPlatformForDesktop(); //Смешивание платформ для десктопа и мобилки
  WidgetsFlutterBinding.ensureInitialized(); // Нужно вызывать чтобы не падало проставление ориентации

  //================================= DI =================================
  await configureDependencies(appEnvironment: appEnvironment);

  //================================= Инициализация плагинов =================================

  //================================= DB =================================
  // Производим миграции [KeyValueStore]
  await _runMigrations();
}

Future<void> _runMigrations() async {
  final keyValueStore = GetIt.I.get<KeyValueStore>();
  final migrator = GetIt.I.get<KeyValueStoreMigrator>();

  await keyValueStore.init();
  await migrator.migrate();
}

Future<void> configureDependencies({
  required AppEnvironment appEnvironment,
}) async {
  final getIt = GetIt.instance
    ..registerSingleton<AppEnvironment>(appEnvironment);

  $initGetIt(getIt, environment: appEnvironment.buildType.getItEnvironmentKey);
}
