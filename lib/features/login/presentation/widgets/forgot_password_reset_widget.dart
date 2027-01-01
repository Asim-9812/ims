import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';
import '../../../../core/utils/validation_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

class ForgotPasswordResetWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController otpController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final PinTheme defaultPinTheme;
  final PinTheme focusedPinTheme;
  final bool obscureNew;
  final bool obscureConfirm;
  final bool isLoading;
  final VoidCallback onToggleNewVisibility;
  final VoidCallback onToggleConfirmVisibility;
  final VoidCallback onResetPressed;

  const ForgotPasswordResetWidget({
    super.key,
    required this.formKey,
    required this.otpController,
    required this.newPasswordController,
    required this.confirmPasswordController,
    required this.defaultPinTheme,
    required this.focusedPinTheme,
    required this.obscureNew,
    required this.obscureConfirm,
    required this.isLoading,
    required this.onToggleNewVisibility,
    required this.onToggleConfirmVisibility,
    required this.onResetPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 700),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Verification Code',
              style: TypographyManager.getLabelLarge(color: ColorManager.black),
            ),
            const SizedBox(height: SpacingManager.md),
            Center(
              child: Pinput(
                length: 6,
                controller: otpController,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                validator: (val) {
                  if (val == null || val.length != 6) {
                    return 'Enter 6-digit code';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: SpacingManager.xl),
            AppTextField(
              label: 'New Password',
              hint: 'Enter new password...',
              controller: newPasswordController,
              obscureText: obscureNew,
              prefixIcon: const Icon(
                Icons.lock_rounded,
                color: ColorManager.black,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  obscureNew
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: ColorManager.grey,
                ),
                onPressed: onToggleNewVisibility,
              ),
              validator: (val) =>
                  ValidationUtils.validatePassword(val, minLength: 6),
            ),
            const SizedBox(height: SpacingManager.xl),
            AppTextField(
              label: 'Confirm Password',
              hint: 'Confirm new password...',
              controller: confirmPasswordController,
              obscureText: obscureConfirm,
              prefixIcon: const Icon(
                Icons.lock_rounded,
                color: ColorManager.black,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  obscureConfirm
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: ColorManager.grey,
                ),
                onPressed: onToggleConfirmVisibility,
              ),
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return 'Please confirm your password';
                }
                if (val != newPasswordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            const SizedBox(height: SpacingManager.xxl),
            AppAnimatedLoadingButton(
              text: 'Reset Password',
              isLoading: isLoading,
              loadingWidth: 160.0,
              onPressed: onResetPressed,
            ),
          ],
        ),
      ),
    );
  }
}
