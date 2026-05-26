import 'package:flutter_clean_architecture/core/error/exceptions.dart';
import 'package:flutter_clean_architecture/core/error/failure.dart';

class ErrorHandler {
  const ErrorHandler();

  Failure handle(Object error) {
    if (error is ServerException) {
      return ServerFailure(error.message);
    }

    if (error is NetworkException) {
      return NetworkFailure(error.message);
    }

    if (error is UnauthorizedException) {
      return const ServerFailure('Unauthorized');
    }

    if (error is NotFoundException) {
      return const ServerFailure('Not found');
    }

    if (error is CacheException) {
      return ServerFailure(error.message);
    }

    return const ServerFailure('Unexpected error occurred');
  }
}
