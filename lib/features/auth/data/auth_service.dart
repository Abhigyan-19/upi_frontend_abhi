import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/token_storage.dart';
import '../../../core/constants/api_endpoints.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';

class AuthService {
  final DioClient _client = DioClient();

  Future<LoginResponse?> login(LoginRequest req) async {
    try {
      await _client.attachToken(); // clear/attach
      final res = await _client.dio.post(ApiEndpoints.login, data: req.toJson());

      if (res.data == null || res.data is! Map<String, dynamic>) {
        throw Exception("Invalid response from server");
      }

      final lr = LoginResponse.fromJson(res.data as Map<String, dynamic>);

      if (lr.token.isEmpty) {
        throw Exception("Login failed: token missing");
      }

      await TokenStorage.saveToken(lr.token);
      return lr;

    } on DioException catch (e) {
      final msg = e.response?.data?.toString() ?? e.message ?? "Network error";
      throw Exception(msg);
    } catch (e) {
      throw Exception("Unexpected error: ${e.toString()}");
    }
  }

  Future<void> register(RegisterRequest req) async {
    try {
      final res =
          await _client.dio.post(ApiEndpoints.register, data: req.toJson());
      if (res.statusCode != 200) {
        throw Exception('Register failed');
      }
    } on DioException catch (e) {
      final msg = e.response?.data?.toString() ?? e.message ?? "Network error";
      throw Exception(msg);
    }
  }

  Future<void> logout() async {
    await TokenStorage.clear();
  }
}
