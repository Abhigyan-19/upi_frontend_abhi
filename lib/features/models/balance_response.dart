class BalanceResponse {
  final String upiId;
  final String balance;
  BalanceResponse({required this.upiId, required this.balance});
  factory BalanceResponse.fromJson(Map<String, dynamic> json) => BalanceResponse(upiId: json['upiId'] ?? '', balance: json['balance']?.toString() ?? '0');
}
