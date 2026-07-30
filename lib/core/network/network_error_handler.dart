import 'package:dio/dio.dart';
import 'api_exception.dart';

class NetworkErrorHandler {
  static ApiException handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Connection timed out. Please check your internet connection.',
          errorType: 'TIMEOUT',
        );

      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        final data = error.response?.data;
        String msg = 'An unexpected server error occurred ($code).';

        if (data is Map && data.containsKey('message')) {
          msg = data['message'].toString();
        }

        switch (code) {
          case 400:
            return ApiException(message: msg, statusCode: 400, errorType: 'BAD_REQUEST');
          case 401:
            return ApiException(message: 'Unauthorized. Please login again.', statusCode: 401, errorType: 'UNAUTHORIZED');
          case 403:
            return ApiException(message: 'Access forbidden.', statusCode: 403, errorType: 'FORBIDDEN');
          case 404:
            return ApiException(message: 'Requested resource not found.', statusCode: 404, errorType: 'NOT_FOUND');
          case 500:
          case 502:
          case 503:
            return ApiException(message: 'Server error ($code). Please try again later.', statusCode: code, errorType: 'SERVER_ERROR');
          default:
            return ApiException(message: msg, statusCode: code, errorType: 'HTTP_ERROR');
        }

      case DioExceptionType.cancel:
        return const ApiException(message: 'Request was cancelled.', errorType: 'CANCELLED');

      case DioExceptionType.connectionError:
        return const ApiException(message: 'No internet connection detected.', errorType: 'NO_INTERNET');

      default:
        return ApiException(
          message: error.message ?? 'An unknown network error occurred.',
          errorType: 'UNKNOWN',
        );
    }
  }
}
