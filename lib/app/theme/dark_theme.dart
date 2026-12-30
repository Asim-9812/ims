import 'package:flutter/material.dart';

import '../../core/managers/color_manager.dart';
import '../../core/managers/dimension_manager.dart';
import '../../core/managers/font_manager.dart';
import '../../core/managers/radius_manager.dart';
import '../../core/managers/spacing_manager.dart';
import '../../core/managers/typography_manager.dart';

ThemeData getDarkTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: FontManager.fontFamily,
    brightness: Brightness.dark,

    colorScheme: const ColorScheme.dark(
      primary: ColorManager.primary,
      onPrimary: ColorManager.white,
      secondary: ColorManager.lightGrey,
      onSecondary: ColorManager.black,
      error: ColorManager.error,
      onError: ColorManager.white,
      surface: ColorManager.surfaceDark,
      onSurface: ColorManager.textPrimaryDark,
    ),

    scaffoldBackgroundColor: ColorManager.backgroundDark,

    appBarTheme: AppBarTheme(
      backgroundColor: ColorManager.surfaceDark,
      foregroundColor: ColorManager.textPrimaryDark,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TypographyManager.getHeadlineMedium(
        color: ColorManager.textPrimaryDark,
      ),
      iconTheme: const IconThemeData(
        color: ColorManager.white,
        size: DimensionManager.iconMedium,
      ),
    ),

    cardTheme: const CardThemeData(
      color: ColorManager.cardDark,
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

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorManager.inputBackgroundDark,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: SpacingManager.lg,
        vertical: SpacingManager.md,
      ),
      border: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.borderDark),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.borderDark),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: RadiusManager.borderMedium,
        borderSide: BorderSide(color: ColorManager.primary, width: 1.5),
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: ColorManager.dividerDark,
      thickness: 1.0,
      space: 1.0,
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: ColorManager.primary,
    ),
  );
}
