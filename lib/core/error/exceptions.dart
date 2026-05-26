/// Base exception for all server/data layer errors
abstract class AppException implements Exception {
  final String message;
  final int? code;

  const AppException({required this.message, this.code});

  @override
  String toString() => 'AppException: $message (code: $code)';
}

class ServerException extends AppException {
  const ServerException({required super.message, super.code});
}

class NetworkException extends AppException {
  const NetworkException({required super.message});
}

class CacheException extends AppException {
  const CacheException({required super.message});
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({required super.message, super.code});
}

class NotFoundException extends AppException {
  const NotFoundException({required super.message, super.code});
}
