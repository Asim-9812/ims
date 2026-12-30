import 'package:flutter/material.dart';

import 'color_manager.dart';
import 'font_manager.dart';

abstract class TypographyManager {
  static TextStyle _getTextStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // Display Styles
  static TextStyle getDisplayLarge({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 32.0,
        fontWeight: FontManager.bold,
        color: color,
        height: 1.2,
      );

  static TextStyle getDisplayMedium({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 28.0,
        fontWeight: FontManager.bold,
        color: color,
        height: 1.2,
      );

  static TextStyle getDisplaySmall({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 24.0,
        fontWeight: FontManager.semiBold,
        color: color,
        height: 1.25,
      );

  // Headline Styles
  static TextStyle getHeadlineLarge({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 22.0,
        fontWeight: FontManager.semiBold,
        color: color,
        height: 1.3,
      );

  static TextStyle getHeadlineMedium({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 20.0,
        fontWeight: FontManager.semiBold,
        color: color,
        height: 1.3,
      );

  static TextStyle getHeadlineSmall({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 18.0,
        fontWeight: FontManager.medium,
        color: color,
        height: 1.35,
      );

  // Title Styles
  static TextStyle getTitleLarge({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 16.0,
        fontWeight: FontManager.semiBold,
        color: color,
        height: 1.4,
      );

  static TextStyle getTitleMedium({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 14.0,
        fontWeight: FontManager.semiBold,
        color: color,
        height: 1.4,
      );

  static TextStyle getTitleSmall({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 13.0,
        fontWeight: FontManager.medium,
        color: color,
        height: 1.4,
      );

  // Body Styles
  static TextStyle getBodyLarge({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 16.0,
        fontWeight: FontManager.regular,
        color: color,
        height: 1.5,
      );

  static TextStyle getBodyMedium({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 14.0,
        fontWeight: FontManager.regular,
        color: color,
        height: 1.5,
      );

  static TextStyle getBodySmall({Color color = ColorManager.grey}) =>
      _getTextStyle(
        fontSize: 12.0,
        fontWeight: FontManager.regular,
        color: color,
        height: 1.5,
      );

  // Label & Component Styles
  static TextStyle getLabelLarge({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 14.0,
        fontWeight: FontManager.medium,
        color: color,
      );

  static TextStyle getLabelMedium({Color color = ColorManager.grey}) =>
      _getTextStyle(
        fontSize: 12.0,
        fontWeight: FontManager.medium,
        color: color,
      );

  static TextStyle getLabelSmall({Color color = ColorManager.grey}) =>
      _getTextStyle(
        fontSize: 10.0,
        fontWeight: FontManager.medium,
        color: color,
      );

  static TextStyle getCaption({Color color = ColorManager.grey}) =>
      _getTextStyle(
        fontSize: 12.0,
        fontWeight: FontManager.light,
        color: color,
      );

  static TextStyle getButtonText({Color color = ColorManager.white}) =>
      _getTextStyle(
        fontSize: 15.0,
        fontWeight: FontManager.semiBold,
        color: color,
        letterSpacing: 0.2,
      );

  static TextStyle getInputText({Color color = ColorManager.black}) =>
      _getTextStyle(
        fontSize: 14.0,
        fontWeight: FontManager.regular,
        color: color,
      );

  static TextStyle getSmallMetadata({Color color = ColorManager.grey}) =>
      _getTextStyle(
        fontSize: 11.0,
        fontWeight: FontManager.regular,
        color: color,
      );
}
