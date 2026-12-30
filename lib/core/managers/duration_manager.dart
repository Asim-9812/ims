abstract class DurationManager {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration extraSlow = Duration(milliseconds: 500);

  static const Duration toastDurationShort = Duration(seconds: 2);
  static const Duration toastDurationLong = Duration(seconds: 4);

  static const Duration splashDelay = Duration(seconds: 2);
}
