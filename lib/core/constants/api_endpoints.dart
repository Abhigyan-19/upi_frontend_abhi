class ApiEndpoints {
  // change base if your backend runs on different host/port
  static const String base = "http://localhost:8080/api";

  // auth
  static const String register = "$base/auth/register";
  static const String login = "$base/auth/login";

  // account
  static const String balance = "$base/account/balance";
  static const String details = "$base/account/details";

  // transactions
  // NOTE: backend controller uses /api/transaction/transfer etc. If backend uses singular "transaction"
  // change path accordingly. Here I keep them matching your backend: /api/transaction/transfer
  static const String transfer = "$base/transaction/transfer";
  static const String history = "$base/transaction/history";
}
