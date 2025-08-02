import 'package:dio/dio.dart';

import 'api_exception.dart';

class ApiClient {
  static final Dio _dio = Dio();

  // 공통 응답 처리 메서드
  static Future<T?> _handleResponse<T>(Future<Response> request) async {
    try {
      final response = await request;
      if (response.statusCode == 200) {
        return response.data as T?;
      } else {
        throw ApiException('HTTP ${response.statusCode}: ${response.statusMessage}');
      }
      // dart 문법으로 dio 예외는 DioException으로 빠짐
    } on DioException catch (e) {
      throw ApiException('네트워크 오류: ${e.message}');
    } catch (e) {
      throw ApiException('예상치 못한 오류: $e');
    }
  }

  // GET 요청
  static Future<T?> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _handleResponse<T>(
      _dio.get(path, queryParameters: queryParameters, options: options),
    );
  }

  // POST 요청
  static Future<T?> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _handleResponse<T>(
      _dio.post(path, data: data, queryParameters: queryParameters, options: options),
    );
  }
}