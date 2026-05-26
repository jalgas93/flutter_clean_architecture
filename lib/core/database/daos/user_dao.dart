import 'package:drift/drift.dart';
import 'package:flutter_clean_architecture/core/database/app_database.dart';
import 'package:flutter_clean_architecture/core/database/tables/user_table.dart';
part 'user_dao.g.dart';

@DriftAccessor(tables: [UserTable])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  //Future<List<UserData>> getAllUsers() => select(userTable).get();

  //Future insertUser(UserCompanion user) => into(userTable).insert(user);
}
