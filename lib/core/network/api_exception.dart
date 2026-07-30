class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? errorType;

  const ApiException({
    required this.message,
    this.statusCode,
    this.errorType,
  });

  @override
  String toString() => 'ApiException(statusCode: $statusCode, message: $message, type: $errorType)';
}
