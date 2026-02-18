import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final _formatter = NumberFormat("#,##0", "id_ID");

  static String format(num value) {
    return "Rp ${_formatter.format(value)}";
  }
}
