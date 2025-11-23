import 'package:dio/dio.dart';

import '../errors/exceptions.dart';

class ApiClient {
  final Dio _dio = Dio();

  ApiClient() {
    _dio.options.baseUrl = 'https://api.example.com';
    _dio.interceptors.add(LogInterceptor());
  }

  Future<Response> get(String endpoint) async {
    try {
      return await _dio.get(endpoint);
    } on DioException {
      throw ServerException();
    }
  }
}
