abstract class AppFailure {
  final String message;
  final int? statusCode;

  const AppFailure({required this.message, this.statusCode});

  @override
  String toString() =>
      '$runtimeType(message: $message, statusCode: $statusCode)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AppFailure &&
        other.message == message &&
        other.statusCode == statusCode;
  }

  @override
  int get hashCode => message.hashCode ^ statusCode.hashCode;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure({
    super.message = 'Unable to connect. Please check your internet connection.',
  });
}

class ServerFailure extends AppFailure {
  const ServerFailure({
    super.message =
        'Something went wrong on our end. Please try again shortly.',
    super.statusCode,
  });
}

class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure({
    super.message = 'Your session has expired. Please sign in again.',
    super.statusCode = 401,
  });
}

class ForbiddenFailure extends AppFailure {
  const ForbiddenFailure({
    super.message = 'You do not have permission to perform this action.',
    super.statusCode = 403,
  });
}

class NotFoundFailure extends AppFailure {
  const NotFoundFailure({
    super.message = 'The requested item was not found.',
    super.statusCode = 404,
  });
}

class ValidationFailure extends AppFailure {
  const ValidationFailure({required super.message, super.statusCode = 422});
}

class BadRequestFailure extends AppFailure {
  const BadRequestFailure({required super.message, super.statusCode = 400});
}

class CacheFailure extends AppFailure {
  const CacheFailure({super.message = 'Failed to access local storage.'});
}

class UnknownFailure extends AppFailure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred. Please try again.',
  });
}
