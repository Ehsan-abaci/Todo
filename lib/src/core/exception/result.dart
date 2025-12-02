import 'error_handler.dart';

/// Utility class to wrap result data
sealed class Result<T> {
  const Result();

  /// Creates an instance of Result containing a value
  const factory Result.success(T value) = Success<T>;

  /// Create an instance of Result containing an error
  const factory Result.error(AppException error) = Error<T>;

  /// Convenience method to cast to Success
  Success<T> get asSuccess => this as Success<T>;

  /// Convenience method to cast to Error
  Error get asError => this as Error<T>;

  /// Fold function to handle both Success and Error cases
  R fold<R>(R Function(T value) onSuccess, R Function(AppException error) onError) {
    if (this is Success<T>) {
      return onSuccess((this as Success<T>).value);
    } else {
      return onError((this as Error<T>).error);
    }
  }
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;

  @override
  String toString() => 'Result<$T>.success($value)';
}

final class Error<T> extends Result<T> {
  const Error(this.error);

  final AppException error;

  @override
  String toString() => 'Result<$T>.error($error)';
}
