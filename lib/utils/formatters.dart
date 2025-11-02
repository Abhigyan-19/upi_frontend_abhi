import 'package:intl/intl.dart';

class Formatters {
  static String currency(double v) => NumberFormat.currency(symbol: '₹').format(v);
}
