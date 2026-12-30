class AppException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const AppException({required this.message, this.statusCode, this.data});

  @override
  String toString() =>
      'AppException(message: $message, statusCode: $statusCode)';
}

class NetworkException extends AppException {
  const NetworkException({
    super.message = 'Unable to connect. Please check your internet connection.',
  });
}

class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'Connection timed out. Please try again.',
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message =
        'Something went wrong on our end. Please try again shortly.',
    super.statusCode,
    super.data,
  });
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Your session has expired. Please sign in again.',
    super.statusCode = 401,
  });
}

class ForbiddenException extends AppException {
  const ForbiddenException({
    super.message = 'You do not have permission to access this resource.',
    super.statusCode = 403,
  });
}

class NotFoundException extends AppException {
  const NotFoundException({
    super.message = 'The requested resource was not found.',
    super.statusCode = 404,
  });
}

class ValidationException extends AppException {
  const ValidationException({
    super.message = 'Validation error occurred.',
    super.statusCode = 422,
    super.data,
  });
}

class BadRequestException extends AppException {
  const BadRequestException({
    super.message = 'Invalid request. Please check your input.',
    super.statusCode = 400,
    super.data,
  });
}

class CacheException extends AppException {
  const CacheException({super.message = 'Failed to load local cached data.'});
}

class UnknownException extends AppException {
  const UnknownException({
    super.message = 'An unexpected error occurred. Please try again.',
  });
}
