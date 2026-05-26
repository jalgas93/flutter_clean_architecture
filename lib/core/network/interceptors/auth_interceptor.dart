import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {

    options.headers['Authorization'] = 'Bearer token';

    super.onRequest(options, handler);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {

    print('RESPONSE: ${response.statusCode}');

    super.onResponse(response, handler);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {

    print('ERROR: ${err.message}');

    super.onError(err, handler);
  }
}
