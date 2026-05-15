import 'dart:async';
import 'dart:async' as BlocOverrides;

import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/app/app_environment.dart';
import 'package:flutter_clean_architecture/app/runner.config.dart';
import 'package:flutter_clean_architecture/app/template_app.dart';
import 'package:flutter_clean_architecture/arch/key_value_store_migrator/key_value_store.dart';
import 'package:flutter_clean_architecture/arch/key_value_store_migrator/key_value_store_migrator.dart';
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
Future<void> run(AppEnvironment appEnvironment) async {
  await initializeFlutterPluginsAndDependencies(appEnvironment: appEnvironment);
  runZonedGuarded(
    () {
      BlocOverrides.runZoned(
        () => runApp(TemplateApp(appEnvironment: appEnvironment)),
        //  blocObserver: blocObserver,
      );
    },
    (error, stackTrace) {
      GetIt.I.get<Logger>().e(
        'Critical Error:',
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
  await GetIt.I.get<KeyValueStore>().init();
  await GetIt.I.get<KeyValueStoreMigrator>().migrate();

}

Future<void> configureDependencies({
  required AppEnvironment appEnvironment,
}) async {
  GetIt.I.registerSingleton<AppEnvironment>(appEnvironment);

  $initGetIt(
    GetIt.instance,
    environment: appEnvironment.buildType.getItEnvironmentKey,
  );
}
