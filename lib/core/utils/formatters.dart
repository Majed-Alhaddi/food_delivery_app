// Small formatting helpers used by providers and receipts.
import 'package:intl/intl.dart';

abstract final class Formatters {
  static String price(double value) => '\$${value.toStringAsFixed(2)}';

  static String dateTime(DateTime value) =>
      DateFormat('yyyy-MM-dd HH:mm:ss').format(value);

  static String date(DateTime value) => DateFormat('MMM d, yyyy').format(value);

  static String time(DateTime value) => DateFormat.jm().format(value);

  static String maskedCardNumber(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return '****';
    final start = digits.length > 4 ? digits.length - 4 : 0;
    return '**** ${digits.substring(start)}';
  }
}
