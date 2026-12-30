import 'package:flutter_test/flutter_test.dart';
import 'package:ims/core/errors/app_exception.dart';
import 'package:ims/core/errors/app_failure.dart';
import 'package:ims/core/errors/error_mapper.dart';

void main() {
  group('ErrorMapper Unit Tests', () {
    test('NetworkException maps to NetworkFailure', () {
      const exception = NetworkException();
      final failure = ErrorMapper.fromObject(exception);
      expect(failure, isA<NetworkFailure>());
      expect(failure.message, contains('internet connection'));
    });

    test('UnauthorizedException maps to UnauthorizedFailure', () {
      const exception = UnauthorizedException();
      final failure = ErrorMapper.fromObject(exception);
      expect(failure, isA<UnauthorizedFailure>());
      expect(failure.statusCode, 401);
    });

    test('Unknown exception returns UnknownFailure', () {
      final failure = ErrorMapper.fromObject('Random raw error message');
      expect(failure, isA<UnknownFailure>());
    });
  });
}
