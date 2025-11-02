class RegisterRequest {
  final String username;
  final String password;
  final String upiId; 
  final String initialBalance;

  RegisterRequest({
    required this.username,
    required this.password,
    required this.upiId,
    required this.initialBalance,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        'upiId': upiId,
        'initialBalance':  double.parse(initialBalance),
      };
}
