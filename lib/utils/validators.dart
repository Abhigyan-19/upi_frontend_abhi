class Validators {
  static bool isNotEmpty(String s) => s.trim().isNotEmpty;
  static bool isPositiveAmount(String s) {
    try {
      final v = double.parse(s);
      return v > 0;
    } catch (_) {
      return false;
    }
  }
}
