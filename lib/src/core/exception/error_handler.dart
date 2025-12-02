class AppException implements Exception {
  final String message;
  final String code;
  final StackTrace? stackTrace;
  final Map<String, dynamic>? parameters;

  AppException({required this.message, this.code = 'UNDEFIEND', this.stackTrace, this.parameters});

  factory AppException.unknown() => AppException(message: 'Something went wrong.');

  Map<String, Object> toMap() => {
    'code': code,
    'message': message,
    if (parameters != null) ...parameters!,
  };

  @override
  String toString() => '[$code] : $message';
}
