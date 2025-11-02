import '../../../core/network/dio_client.dart';
import '../../../core/constants/api_endpoints.dart';

class TransactionService {
  final _client = DioClient();

  Future<Map<String, dynamic>> transfer(String toUpi, String amount, String reference) async {
    await _client.attachToken();
    final res = await _client.dio.post(ApiEndpoints.transfer, data: {'toUpiId': toUpi, 'amount': amount, 'reference': reference});
    return Map<String, dynamic>.from(res.data);
  }

  Future<List<dynamic>> history() async {
    await _client.attachToken();
    final res = await _client.dio.get(ApiEndpoints.history);
    if (res.statusCode == 200 && res.data is List) {
      return List<dynamic>.from(res.data);
    }
    return [];
  }
}
