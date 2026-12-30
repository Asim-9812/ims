import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import '../managers/dimension_manager.dart';
import '../managers/icon_manager.dart';
import '../managers/spacing_manager.dart';
import '../managers/typography_manager.dart';
import 'app_button.dart';

class AppErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final String retryText;

  const AppErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
    this.retryText = 'Try Again',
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
            const Icon(
              IconManager.error,
              size: DimensionManager.iconExtraLarge * 1.2,
              color: ColorManager.error,
            ),
            const SizedBox(height: SpacingManager.lg),
            Text(
              'Something Went Wrong',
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
            if (onRetry != null) ...[
              const SizedBox(height: SpacingManager.xl),
              AppButton(
                text: retryText,
                icon: IconManager.refresh,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
