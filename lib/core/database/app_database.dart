
import 'package:drift/drift.dart';
import 'package:flutter_clean_architecture/core/database/daos/user_dao.dart';
import 'package:flutter_clean_architecture/core/database/tables/user_table.dart';
part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    // сюда таблицы
     UserTable,
  ],
  daos: [
    // сюда DAO
    UserDao
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  int get schemaVersion => 2;

  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      // миграции
    },
  );
}