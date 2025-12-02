import 'package:flutter/foundation.dart' show PlatformDispatcher, kDebugMode;
import 'package:flutter/material.dart';
import 'package:todo/main.dart';
import 'package:todo/src/core/managers/string_manager.dart';
import 'package:todo/src/core/exception/error_logger.dart';

class AppBootstrap {
  Widget createRootWidget() {
    final logger = ErrorLogger();
    registerErrorHandlers(logger);

    return const App();
  }

  // Register Flutter error handlers
  void registerErrorHandlers(ErrorLogger logger) {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      logger.logError(details.exception, details.stack);
    };
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      logger.logError(error, stack);
      return true;
    };
    ErrorWidget.builder = (FlutterErrorDetails details) {
      final String errorMessage =
          kDebugMode ? details.toString() : AppStrings.problemOnRunningApplication;

      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 80),
                  const SizedBox(height: 24),
                  const Text(AppStrings.errorOccurred, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  Text(errorMessage, textAlign: TextAlign.center),
                  const SizedBox(height: 32),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    onPressed: () {
                      // [Todo]: Add logic to contact to support
                    },
                    icon: const Icon(Icons.email_rounded, color: Colors.white),
                    label: const Text(AppStrings.contactToSupport),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    };
  }
}
