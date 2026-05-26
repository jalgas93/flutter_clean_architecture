import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_clean_architecture/app/app_environment.dart';
import 'package:flutter_clean_architecture/config/app_config.dart';
import 'package:flutter_clean_architecture/core/di/service_locator.dart';
import 'package:flutter_clean_architecture/core/error/error_mapper.dart';
import 'package:flutter_clean_architecture/core/network/interceptors/auth_interceptor.dart';
import 'package:flutter_clean_architecture/core/network/interceptors/error_interceptor.dart';
import 'package:injectable/injectable.dart';

final appEnvironment = getIt<AppEnvironment>();

@lazySingleton
class DioClient {
  final Dio dio;

  DioClient(this.dio) {
    dio.options = BaseOptions(
      baseUrl: AppConfig.apiBaseUrl(appEnvironment),
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );

    dio.interceptors.addAll([
      AuthInterceptor(),
      ErrorInterceptor(),
      if (kDebugMode)
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          responseHeader: false,
        ),
    ]);
  }

  // ================= GET =================

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _wrapRequest(
      () => dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
    );
  }

  // ================= POST =================

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _wrapRequest(
      () => dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
    );
  }

  // ================= PUT =================

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _wrapRequest(
      () => dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
    );
  }

  // ================= DELETE =================

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _wrapRequest(
      () => dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
    );
  }

  // ================= DOWNLOAD =================

  Future<Response<dynamic>> download(String path, dynamic savePath) async {
    return _wrapRequest(() => dio.download(path, savePath));
  }

  // ================= WRAPPER =================

  Future<T> _wrapRequest<T>(Future<T> Function() request) async {
    try {
      return await request();
    } catch (e) {
      throw ErrorMapper.map(e);
    }
  }
}
