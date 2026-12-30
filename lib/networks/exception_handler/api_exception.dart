import 'package:dio/dio.dart';

final class ApiException implements Exception {
  const ApiException(this.code, this.message, {this.statusCode});
  final String code;
  final String message;
  final int? statusCode;

  factory ApiException.fromDio(DioException error) {
    final status = error.response?.statusCode;
    final (code, message) = switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => (
        'TIMEOUT',
        'Connection timed out. Please try again.',
      ),
      DioExceptionType.connectionError => (
        'NETWORK_ERROR',
        'Check your internet connection.',
      ),
      DioExceptionType.cancel => ('CANCELLED', 'Request cancelled.'),
      _ => switch (status) {
        400 || 422 => ('VALIDATION', 'Check your input.'),
        401 => ('UNAUTHORIZED', 'Please sign in again.'),
        403 => ('FORBIDDEN', 'You do not have access.'),
        404 => ('NOT_FOUND', 'Item not found.'),
        409 => ('CONFLICT', 'Data changed. Refresh and try again.'),
        429 => ('RATE_LIMIT', 'Too many requests. Try again shortly.'),
        _ => ('API_ERROR', 'Something went wrong. Please try again.'),
      },
    };
    return ApiException(code, message, statusCode: status);
  }

  @override
  String toString() => '$code: $message';
}
