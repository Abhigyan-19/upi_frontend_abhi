class TransactionResponse {
  final int? id;
  final String fromUpi;
  final String toUpi;
  final String amount;
  final String status;
  final String? reference;
  final String? timestamp; // ✅ Added

  TransactionResponse({
    this.id,
    required this.fromUpi,
    required this.toUpi,
    required this.amount,
    required this.status,
    this.reference,
    this.timestamp, // ✅ Added
  });

  factory TransactionResponse.fromJson(Map<String, dynamic> json) {
    return TransactionResponse(
      id: (json['id'] as num?)?.toInt(),
      fromUpi: json['fromUpi'] ?? '',
      toUpi: json['toUpi'] ?? '',
      amount: json['amount']?.toString() ?? '',
      status: json['status'] ?? '',
      reference: json['reference'],
      timestamp: json['timestamp'] ?? json['createdAt'], // ✅ Supports both
    );
  }
}
