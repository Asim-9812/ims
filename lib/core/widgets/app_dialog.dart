import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import '../managers/radius_manager.dart';
import '../managers/spacing_manager.dart';
import '../managers/typography_manager.dart';
import 'app_button.dart';

abstract class AppDialog {
  static Future<T?> showCustomDialog<T>({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool isDanger = false,
  }) {
    return showDialog<T>(
      context: context,
      builder: (context) => AlertDialog(
        shape: const RoundedRectangleBorder(
          borderRadius: RadiusManager.borderLarge,
        ),
        backgroundColor: ColorManager.surfaceLight,
        title: Text(
          title,
          style: TypographyManager.getHeadlineMedium(color: ColorManager.black),
        ),
        content: Text(
          message,
          style: TypographyManager.getBodyMedium(color: ColorManager.black),
        ),
        actionsPadding: const EdgeInsets.all(SpacingManager.lg),
        actions: [
          if (cancelText != null)
            AppButton.outlined(
              text: cancelText,
              onPressed: () {
                Navigator.of(context).pop();
                onCancel?.call();
              },
            ),
          if (confirmText != null)
            AppButton(
              text: confirmText,
              type: isDanger ? AppButtonType.secondary : AppButtonType.primary,
              onPressed: () {
                Navigator.of(context).pop();
                onConfirm?.call();
              },
            ),
        ],
      ),
    );
  }
}
