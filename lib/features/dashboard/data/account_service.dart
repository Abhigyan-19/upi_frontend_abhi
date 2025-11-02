import '../../../core/network/dio_client.dart';
import '../../../core/constants/api_endpoints.dart';

class AccountService {
  final _client = DioClient();

  Future<String> getBalance() async {
    await _client.attachToken();
    final res = await _client.dio.get(ApiEndpoints.balance);
    if (res.statusCode == 200 && res.data is Map && res.data.containsKey('balance')) {
      return res.data['balance'].toString();
    }
    throw Exception('Failed to fetch balance');
  }
}
