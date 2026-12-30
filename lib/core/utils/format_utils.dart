import 'package:intl/intl.dart';

abstract class FormatUtils {
  static String formatCurrency(num? amount, {String symbol = '\$'}) {
    if (amount == null) return '${symbol}0.00';
    final formatter = NumberFormat.currency(symbol: symbol, decimalDigits: 2);
    return formatter.format(amount);
  }

  static String formatNumber(num? number) {
    if (number == null) return '0';
    final formatter = NumberFormat('#,##0');
    return formatter.format(number);
  }

  static String truncateText(String text, {int maxLength = 30}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
}
