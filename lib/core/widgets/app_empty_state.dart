import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import '../managers/dimension_manager.dart';
import '../managers/icon_manager.dart';
import '../managers/spacing_manager.dart';
import '../managers/typography_manager.dart';
import 'app_button.dart';

class AppEmptyState extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? actionText;
  final VoidCallback? onAction;

  const AppEmptyState({
    super.key,
    this.title = 'No Data Found',
    this.message = 'There is no information available at the moment.',
    this.icon = IconManager.info,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(SpacingManager.xxl),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: DimensionManager.iconExtraLarge * 1.5,
              color: ColorManager.grey,
            ),
            const SizedBox(height: SpacingManager.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TypographyManager.getHeadlineSmall(
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: SpacingManager.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TypographyManager.getBodyMedium(color: ColorManager.grey),
            ),
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: SpacingManager.xl),
              AppButton(text: actionText!, onPressed: onAction),
            ],
          ],
        ),
      ),
    );
  }
}
