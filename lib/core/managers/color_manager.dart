import 'package:flutter/material.dart';

abstract class ColorManager {
  // Exact Brand Palette
  static const Color primary = Color(0xFFFD3706);
  static const Color black = Color(0xFF222026);
  static const Color success = Color(0xFF00BF00);
  static const Color progress = Color(0xFF226C87);
  static const Color error = Color(0xFFE03215);
  static const Color warning = Color(0xFFF8D672);
  static const Color darkGrey = Color(0xFFDBDBDB);
  static const Color lightGrey = Color(0xFFF4F4F4);
  static const Color grey = Color(0xFFA7A7A7);

  // Derived Semantic Colors - Light Mode
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF222026);
  static const Color textSecondaryLight = Color(0xFFA7A7A7);
  static const Color borderLight = Color(0xFFDBDBDB);
  static const Color dividerLight = Color(0xFFF4F4F4);
  static const Color inputBackgroundLight = Color(0xFFF4F4F4);

  // Derived Semantic Colors - Dark Mode
  static const Color backgroundDark = Color(0xFF141318);
  static const Color surfaceDark = Color(0xFF222026);
  static const Color cardDark = Color(0xFF2A2830);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFDBDBDB);
  static const Color borderDark = Color(0xFF3A3842);
  static const Color dividerDark = Color(0xFF2A2830);
  static const Color inputBackgroundDark = Color(0xFF2A2830);

  // Common Semantic Colors
  static const Color disabled = Color(0xFFDBDBDB);
  static const Color disabledText = Color(0xFFA7A7A7);
  static const Color overlay = Color(0x80000000);
  static const Color transparent = Colors.transparent;
  static const Color white = Color(0xFFFFFFFF);
}
