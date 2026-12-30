import 'package:dio/dio.dart';

import 'app_exception.dart';
import 'app_failure.dart';

abstract class ErrorMapper {
  static AppFailure fromObject(dynamic error) {
    if (error is AppFailure) {
      return error;
    }
    if (error is AppException) {
      return _fromAppException(error);
    }
    if (error is DioException) {
      return _fromDioException(error);
    }
    return UnknownFailure(
      message: error?.toString() ?? 'An unexpected error occurred.',
    );
  }

  static AppFailure _fromAppException(AppException exception) {
    if (exception is NetworkException) {
      return const NetworkFailure();
    }
    if (exception is TimeoutException) {
      return const ServerFailure(
        message: 'Connection timed out. Please try again.',
      );
    }
    if (exception is UnauthorizedException) {
      return const UnauthorizedFailure();
    }
    if (exception is ForbiddenException) {
      return const ForbiddenFailure();
    }
    if (exception is NotFoundException) {
      return const NotFoundFailure();
    }
    if (exception is ValidationException) {
      return ValidationFailure(message: exception.message);
    }
    if (exception is BadRequestException) {
      return BadRequestFailure(message: exception.message);
    }
    if (exception is ServerException) {
      return ServerFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      );
    }
    if (exception is CacheException) {
      return const CacheFailure();
    }
    return UnknownFailure(message: exception.message);
  }

  static AppFailure _fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerFailure(
          message: 'Connection timed out. Please try again.',
        );
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.cancel:
        return const UnknownFailure(message: 'Request was cancelled.');
      case DioExceptionType.badResponse:
        final response = dioException.response;
        final statusCode = response?.statusCode;
        final extractedMessage = _extractMessageFromResponse(response?.data);

        switch (statusCode) {
          case 400:
            return BadRequestFailure(
              message:
                  extractedMessage ?? 'Bad request. Please check your input.',
            );
          case 401:
            return const UnauthorizedFailure();
          case 403:
            return const ForbiddenFailure();
          case 404:
            return const NotFoundFailure();
          case 422:
            return ValidationFailure(
              message:
                  extractedMessage ??
                  'Validation failed. Please verify your data.',
            );
          case 500:
          case 502:
          case 503:
          case 504:
            return ServerFailure(
              message: 'Server error ($statusCode). Please try again later.',
              statusCode: statusCode,
            );
          default:
            return ServerFailure(
              message:
                  extractedMessage ?? 'Server response error ($statusCode).',
              statusCode: statusCode,
            );
        }
      case DioExceptionType.badCertificate:
        return const NetworkFailure(message: 'Security validation failed.');
      case DioExceptionType.unknown:
      default:
        return const UnknownFailure();
    }
  }

  static String? _extractMessageFromResponse(dynamic responseData) {
    if (responseData == null) return null;
    if (responseData is Map<String, dynamic>) {
      if (responseData.containsKey('message') &&
          responseData['message'] is String) {
        return responseData['message'] as String;
      }
      if (responseData.containsKey('error') &&
          responseData['error'] is String) {
        return responseData['error'] as String;
      }
      if (responseData.containsKey('errors') && responseData['errors'] is Map) {
        final errorsMap = responseData['errors'] as Map;
        if (errorsMap.isNotEmpty) {
          final firstVal = errorsMap.values.first;
          if (firstVal is List && firstVal.isNotEmpty) {
            return firstVal.first.toString();
          }
          return firstVal.toString();
        }
      }
    }
    return null;
  }
}
