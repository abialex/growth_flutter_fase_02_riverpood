import 'package:dio/dio.dart' as dio_pkg;

import '../errors/api_exception.dart';
import 'http_client.dart';

class DioClient implements HttpClient {
  final dio_pkg.Dio _dio;

  DioClient(this._dio);

  @override
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
      );

      final data = response.data;
      if (data == null) {
        throw const ApiException(message: 'Empty response from server');
      }

      return data;
    } on dio_pkg.DioException catch (error) {
      throw ApiException(
        message: error.message ?? 'Unexpected network error',
        statusCode: error.response?.statusCode,
      );
    }
  }
}
