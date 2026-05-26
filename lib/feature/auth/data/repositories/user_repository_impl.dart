import 'package:flutter_clean_architecture/feature/auth/data/mappers/user_mapper.dart';
import 'package:flutter_clean_architecture/feature/auth/data/services/user_service.dart';
import 'package:flutter_clean_architecture/feature/auth/domain/entities/user.dart';
import 'package:flutter_clean_architecture/feature/auth/domain/repositories/user_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final UserService _userService;

  UserRepositoryImpl({required UserService userService})
    : _userService = userService;

  @override
  Future<User> getUser() async{
    final userModel = await _userService.getUser();

    return userModel.toEntity();
  }
}
