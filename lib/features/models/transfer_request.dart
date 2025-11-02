class TransferRequestModel {
  final String toUpi;
  final String amount;
  final String reference;
  TransferRequestModel({required this.toUpi, required this.amount, required this.reference});

  Map<String, dynamic> toJson() => {'toUpiId': toUpi, 'amount': amount, 'reference': reference};
}
