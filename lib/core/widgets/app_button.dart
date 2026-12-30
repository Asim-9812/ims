import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../managers/color_manager.dart';
import '../managers/dimension_manager.dart';
import '../managers/radius_manager.dart';
import '../managers/spacing_manager.dart';
import '../managers/typography_manager.dart';
import 'app_loader.dart';

enum AppButtonType { primary, secondary, outlined, text }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
  });

  const AppButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
  }) : type = AppButtonType.secondary;

  const AppButton.outlined({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
  }) : type = AppButtonType.outlined;

  const AppButton.text({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
  }) : type = AppButtonType.text;

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? DimensionManager.buttonHeightMedium;
    final effectiveOnPressed = (isDisabled || isLoading) ? null : onPressed;

    return SizedBox(
      width: width,
      height: effectiveHeight,
      child: _buildButtonChild(context, effectiveOnPressed),
    );
  }

  Widget _buildButtonChild(BuildContext context, VoidCallback? callback) {
    switch (type) {
      case AppButtonType.primary:
        return ElevatedButton(
          onPressed: callback,
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.primary,
            disabledBackgroundColor: ColorManager.disabled,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: RadiusManager.borderRounded,
            ),
          ),
          child: _buildContent(context, ColorManager.white),
        );
      case AppButtonType.secondary:
        return ElevatedButton(
          onPressed: callback,
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.black,
            disabledBackgroundColor: ColorManager.disabled,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: RadiusManager.borderRounded,
            ),
          ),
          child: _buildContent(context, ColorManager.white),
        );
      case AppButtonType.outlined:
        return OutlinedButton(
          onPressed: callback,
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: isDisabled ? ColorManager.disabled : ColorManager.primary,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: RadiusManager.borderRounded,
            ),
          ),
          child: _buildContent(
            context,
            isDisabled ? ColorManager.disabledText : ColorManager.primary,
          ),
        );
      case AppButtonType.text:
        return TextButton(
          onPressed: callback,
          style: TextButton.styleFrom(
            shape: const RoundedRectangleBorder(
              borderRadius: RadiusManager.borderRounded,
            ),
          ),
          child: _buildContent(
            context,
            isDisabled ? ColorManager.disabledText : ColorManager.primary,
          ),
        );
    }
  }

  Widget _buildContent(BuildContext context, Color textColor) {
    if (isLoading) {
      return AppLoader.small(color: textColor);
    }

    final children = <Widget>[];
    if (icon != null) {
      children.add(
        Icon(icon, size: DimensionManager.iconSmall, color: textColor),
      );
      children.add(const SizedBox(width: SpacingManager.sm));
    }
    children.add(
      Text(text, style: TypographyManager.getButtonText(color: textColor)),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }
}

class AppAnimatedLoadingButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double height;
  final Color backgroundColor;
  final double loadingWidth;

  const AppAnimatedLoadingButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.height = DimensionManager.buttonHeightMedium,
    this.backgroundColor = ColorManager.black,
    this.loadingWidth = 140.0,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final targetWidth = isLoading ? loadingWidth : constraints.maxWidth;
        return Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            width: targetWidth,
            height: height,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: RadiusManager.borderRounded,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: isLoading ? null : onPressed,
                borderRadius: RadiusManager.borderRounded,
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: isLoading
                        ? const Padding(
                            key: ValueKey('loader'),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 14.0,
                            ),
                            child: LoadingIndicator(
                              indicatorType: Indicator.ballPulseSync,
                              colors: [ColorManager.white],
                            ),
                          )
                        : Text(
                            text,
                            key: const ValueKey('text'),
                            style: TypographyManager.getButtonText(
                              color: ColorManager.white,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
