import 'package:intl/intl.dart';

abstract class AppDateUtils {
  static const String defaultDateFormat = 'yyyy-MM-dd';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String timeFormat = 'HH:mm';

  static String formatDate(
    DateTime? date, {
    String format = displayDateFormat,
  }) {
    if (date == null) return '';
    return DateFormat(format).format(date);
  }

  static DateTime? parseDate(
    String? dateStr, {
    String format = defaultDateFormat,
  }) {
    if (dateStr == null || dateStr.trim().isEmpty) return null;
    try {
      return DateFormat(format).parse(dateStr);
    } catch (_) {
      return null;
    }
  }

  static String formatTime(DateTime? date) {
    if (date == null) return '';
    return DateFormat(timeFormat).format(date);
  }
}
