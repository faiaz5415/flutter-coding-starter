import 'package:dio/dio.dart';

import 'exception_handler/api_exception.dart';

class ApiAccess {
  const ApiAccess(this._dio);
  final Dio _dio;

  Future<T> request<T>({
    required String path,
    String method = 'GET',
    Object? body,
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
    required T Function(Object?) decode,
  }) async {
    try {
      final response = await _dio.request<Object?>(
        path,
        data: body,
        queryParameters: query,
        cancelToken: cancelToken,
        options: Options(method: method),
      );
      final data = response.data;
      // Adapt this check to the real server contract; JSONPlaceholder returns raw JSON.
      if (data is Map && (data['success'] == false || data['error'] is Map)) {
        throw const ApiException(
          'BUSINESS_ERROR',
          'The server could not complete the request.',
        );
      }
      return decode(data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } on FormatException {
      throw const ApiException(
        'INVALID_RESPONSE',
        'Unexpected server response.',
      );
    } on TypeError {
      throw const ApiException(
        'INVALID_RESPONSE',
        'Unexpected server response.',
      );
    }
  }
}
