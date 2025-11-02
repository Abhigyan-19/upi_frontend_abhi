import 'package:dio/dio.dart';
import '../constants/api_endpoints.dart';
import 'token_storage.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiEndpoints.base,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      contentType: 'application/json',
    ));
    // optional: log
    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  late Dio _dio;

  Dio get dio => _dio;

  /// call this before any request to ensure token header present
  Future<void> attachToken() async {
    final token = await TokenStorage.getToken();
    if (token != null && token.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }
}
