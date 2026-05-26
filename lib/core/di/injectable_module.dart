import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

@module
abstract class InjectableModule {
  // External dependencies that can't be annotated
  @lazySingleton
  Dio dio() => Dio();

  // @singleton
  // @preResolve
  // Future<AppDatabase> get database => _initializeDatabase();

  @lazySingleton
  InternetConnectionChecker get internetConnectionChecker =>
      InternetConnectionChecker.createInstance();

  // Future<AppDatabase> _initializeDatabase() async {
  //   return await $FloorAppDatabase
  //       .databaseBuilder('app_database.db')
  //       .addMigrations([
  //         Migration(1, 2, (database) async {
  //           // Migration implementation
  //         }),
  //       ])
  //       .build();
  // }
}
