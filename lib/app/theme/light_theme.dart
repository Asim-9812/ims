import 'package:flutter/material.dart';

import '../../core/managers/color_manager.dart';
import '../../core/managers/dimension_manager.dart';
import '../../core/managers/font_manager.dart';
import '../../core/managers/radius_manager.dart';
import '../../core/managers/spacing_manager.dart';
import '../../core/managers/typography_manager.dart';

ThemeData getLightTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: FontManager.fontFamily,
    brightness: Brightness.light,

    colorScheme: const ColorScheme.light(
      primary: ColorManager.primary,
      onPrimary: ColorManager.white,
      secondary: ColorManager.black,
      onSecondary: ColorManager.white,
      error: ColorManager.error,
      onError: ColorManager.white,
      surface: ColorManager.surfaceLight,
      onSurface: ColorManager.textPrimaryLight,
    ),

    scaffoldBackgroundColor: ColorManager.backgroundLight,

    appBarTheme: AppBarTheme(
      backgroundColor: ColorManager.surfaceLight,
      foregroundColor: ColorManager.textPrimaryLight,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TypographyManager.getHeadlineMedium(
        color: ColorManager.textPrimaryLight,
      ),
      iconTheme: const IconThemeData(
        color: ColorManager.black,
        size: DimensionManager.iconMedium,
      ),
    ),

    cardTheme: const CardThemeData(
      color: ColorManager.cardLight,
      elevation: DimensionManager.elevationSmall,
      shape: RoundedRectangleBorder(borderRadius: RadiusManager.borderMedium),
      margin: EdgeInsets.zero,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.primary,
        foregroundColor: ColorManager.white,
        disabledBackgroundColor: ColorManager.disabled,
        elevation: 0,
        minimumSize: const Size.fromHeight(DimensionManager.buttonHeightMedium),
        shape: const RoundedRectangleBorder(
          borderRadius: RadiusManager.borderMedium,
        ),
        textStyle: TypographyManager.getButtonText(),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ColorManager.primary,
        side: const BorderSide(color: ColorManager.primary),
        minimumSize: const Size.fromHeight(DimensionManager.buttonHeightMedium),
        shape: const RoundedRectangleBorder(
          borderRadius: RadiusManager.borderMedium,
        ),
        textStyle: TypographyManager.getButtonText(color: ColorManager.primary),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ColorManager.primary,
        shape: const RoundedRectangleBorder(
          borderRadius: RadiusManager.borderMedium,
        ),
        textStyle: TypographyManager.getButtonText(color: ColorManager.primary),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorManager.inputBackgroundLight,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: SpacingManager.lg,
        vertical: SpacingManager.md,
      ),
      border: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.borderLight),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.borderLight),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.primary, width: 1.5),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.error),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.error, width: 1.5),
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: ColorManager.dividerLight,
      thickness: 1.0,
      space: 1.0,
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: ColorManager.primary,
    ),
  );
}
