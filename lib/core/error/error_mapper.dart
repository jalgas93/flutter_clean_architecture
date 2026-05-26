import 'package:dio/dio.dart';

import 'package:flutter_clean_architecture/core/error/exceptions.dart';

abstract final class ErrorMapper {
  const ErrorMapper._();

  static Exception map(Object error) {
    // ================= DIO =================

    if (error is DioException) {
      return _mapDioException(error);
    }

    // ================= EXISTING APP EXCEPTION =================

    if (error is AppException) {
      return error;
    }

    // ================= UNKNOWN =================

    return const ServerException(message: 'Unexpected error occurred');
  }

  // ================= PRIVATE =================

  static Exception _mapDioException(DioException error) {
    switch (error.type) {
      // CONNECTION

      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(message: 'Connection timeout');

      // INTERNET

      case DioExceptionType.connectionError:
        return const NetworkException(message: 'No internet connection');

      // BAD RESPONSE

      case DioExceptionType.badResponse:
        return _mapStatusCode(error.response?.statusCode, error.response?.data);

      // CANCEL

      case DioExceptionType.cancel:
        return const ServerException(message: 'Request cancelled');

      // UNKNOWN

      case DioExceptionType.unknown:
      default:
        return const ServerException(message: 'Unexpected server error');
    }
  }

  static Exception _mapStatusCode(int? statusCode, dynamic data) {
    final message = data is Map<String, dynamic>
        ? data['message']?.toString()
        : null;

    switch (statusCode) {
      case 400:
        return ServerException(
          message: message ?? 'Bad request',
          code: statusCode,
        );

      case 401:
        return UnauthorizedException(
          message: message ?? 'Unauthorized',
          code: statusCode,
        );

      case 403:
        return ServerException(
          message: message ?? 'Forbidden',
          code: statusCode,
        );

      case 404:
        return NotFoundException(
          message: message ?? 'Resource not found',
          code: statusCode,
        );

      case 500:
        return ServerException(
          message: message ?? 'Internal server error',
          code: statusCode,
        );

      default:
        return ServerException(
          message: message ?? 'Server error',
          code: statusCode,
        );
    }
  }
}
