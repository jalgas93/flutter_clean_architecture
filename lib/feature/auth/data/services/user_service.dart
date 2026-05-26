import 'package:flutter_clean_architecture/feature/auth/data/models/user_model.dart';

abstract interface class UserService {
  Future<UserModel> getUser();

}
