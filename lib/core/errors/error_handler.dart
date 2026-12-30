import 'package:flutter/foundation.dart';

import 'app_failure.dart';
import 'error_mapper.dart';

abstract class ErrorHandler {
  static AppFailure handle(dynamic error, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      debugPrint('=== Error Captured ===');
      debugPrint('Error: $error');
      if (stackTrace != null) {
        debugPrint('StackTrace: $stackTrace');
      }
      debugPrint('======================');
    }

    return ErrorMapper.fromObject(error);
  }
}
