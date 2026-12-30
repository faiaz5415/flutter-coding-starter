import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../endpoints.dart';
import 'api_log_interceptor.dart';

abstract final class DioClient {
  static Dio create({String baseUrl = Endpoints.baseUrl}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json'},
        followRedirects: false,
      ),
    );
    if (kDebugMode) dio.interceptors.add(ApiLogInterceptor());
    return dio;
  }
}
