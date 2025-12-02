import 'dart:developer' show log;
import 'dart:developer';

import 'package:todo/src/core/exception/error_handler.dart';

class ErrorLogger {
  Future<void> logError(Object error, [StackTrace? stackTrace]) async {
    log('Error: $error, StackTrace: $stackTrace');
  }

  Future<void> logAppException(AppException exception) async {
    log(exception.message);
  }
}