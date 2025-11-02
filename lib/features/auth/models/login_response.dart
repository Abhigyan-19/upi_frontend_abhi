class LoginResponse {
  final String token;
  final String username;
  LoginResponse({required this.token, required this.username});
  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      LoginResponse(token: json['token'] ?? '', username: json['username'] ?? '');
}
