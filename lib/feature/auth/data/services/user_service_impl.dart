
import 'package:flutter_clean_architecture/feature/auth/data/models/user_model.dart';
import 'package:flutter_clean_architecture/feature/auth/data/services/user_service.dart';

class UserServiceImpl implements UserService {
  @override
  Future<UserModel> getUser() async {
    await Future.delayed(const Duration(seconds: 1));

    final json = {
      'userId': 1,
      'phone': '+998901234567',
      'firstname': 'Jalgasbay',
      'lastname': 'Ungarbaev',
      'role': 'admin',
      'device': {
        'language': 'ru',
        'fcmToken': 'test_fcm_token',
        'deviceName': 'iPhone 15',
        'deviceUuid': 'uuid-123',
        'appBuildVersion': '1.0.0',
      },
      'location': {
        'latitude': 41.2995,
        'longitude': 69.2401,
        'country': 'Uzbekistan',
        'region': 'Tashkent',
        'city': 'Tashkent',
        'address': 'Amir Temur street',
      },
      'car': {
        'carNumber': '01A123BC',
        'connectors': [
          {
            'id': 1,
            'name': 'Type 2',
            'type': 'AC',
          },
          {
            'id': 2,
            'name': 'CCS Combo',
            'type': 'DC',
          },
        ],
      },
      'account': {
        'accountId': 1001,
        'balance': 250000,
        'ccy': 'UZS',
      },
    };

    return UserModel.fromJson(json);
  }
}