import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import '../managers/dimension_manager.dart';
import '../managers/duration_manager.dart';
import '../managers/icon_manager.dart';
import '../managers/radius_manager.dart';
import '../managers/spacing_manager.dart';
import '../managers/typography_manager.dart';

enum ToastType { success, error, warning, info }

abstract class AppToast {
  static void showSuccess(BuildContext context, String message) {
    _show(context, message: message, type: ToastType.success);
  }

  static void showError(BuildContext context, String message) {
    _show(context, message: message, type: ToastType.error);
  }

  static void showWarning(BuildContext context, String message) {
    _show(context, message: message, type: ToastType.warning);
  }

  static void showInfo(BuildContext context, String message) {
    _show(context, message: message, type: ToastType.info);
  }

  static void _show(
    BuildContext context, {
    required String message,
    required ToastType type,
  }) {
    final scaffoldMessenger = ScaffoldMessenger.maybeOf(context);
    if (scaffoldMessenger == null) return;

    scaffoldMessenger.hideCurrentSnackBar();

    final config = _getToastConfig(type);

    scaffoldMessenger.showSnackBar(
      SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        duration: type == ToastType.error
            ? DurationManager.toastDurationLong
            : DurationManager.toastDurationShort,
        margin: const EdgeInsets.fromLTRB(
          SpacingManager.lg,
          SpacingManager.lg,
          SpacingManager.lg,
          90.0, // Ensures ample clearance above floating bottom nav bars
        ),
        padding: EdgeInsets.zero,
        content: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: SpacingManager.lg,
            vertical: SpacingManager.md,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E24), // Sleek dark minimal background
            borderRadius: RadiusManager.borderRounded,
            border: Border.all(
              color: config.accentColor.withValues(alpha: 0.3),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  color: config.accentColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: SpacingManager.md),
              Expanded(
                child: Text(
                  message,
                  style: TypographyManager.getBodyMedium(
                    color: ColorManager.white,
                  ),
                ),
              ),
              const SizedBox(width: SpacingManager.sm),
              Icon(
                config.icon,
                color: config.accentColor,
                size: DimensionManager.iconSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static _ToastConfig _getToastConfig(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const _ToastConfig(
          accentColor: ColorManager.success,
          icon: IconManager.success,
        );
      case ToastType.error:
        return const _ToastConfig(
          accentColor: ColorManager.error,
          icon: IconManager.error,
        );
      case ToastType.warning:
        return const _ToastConfig(
          accentColor: ColorManager.warning,
          icon: IconManager.warning,
        );
      case ToastType.info:
        return const _ToastConfig(
          accentColor: ColorManager.progress,
          icon: IconManager.info,
        );
    }
  }
}

class _ToastConfig {
  final Color accentColor;
  final IconData icon;

  const _ToastConfig({required this.accentColor, required this.icon});
}
