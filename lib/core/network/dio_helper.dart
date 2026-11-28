import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

class DioHelper {
  late final Dio _dio;

  DioHelper() {
    // 1. إعدادات Dio الأساسية
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // 2. إضافة المراقب (Interceptor) لطباعة تفاصيل الطلبات والردود
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      ),
    );
  }

  // دالة موحدة لجلب البيانات (GET)
  Future<Response> getData({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.get(endpoint, queryParameters: queryParameters);
  }

  // دالة موحدة لإرسال البيانات (POST)
  Future<Response> postData({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    return await _dio.post(endpoint, data: data);
  }
}
