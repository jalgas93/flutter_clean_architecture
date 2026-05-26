
import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor {

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {

    switch (err.response?.statusCode) {
      case 400:
        print('Bad request');
        break;

      case 401:
        print('Unauthorized');
        break;

      case 500:
        print('Server error');
        break;

      default:
        print('Unknown error');
    }

    super.onError(err, handler);
  }
}