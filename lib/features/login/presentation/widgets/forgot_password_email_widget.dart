import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/utils/validation_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

class ForgotPasswordEmailWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final bool isLoading;
  final VoidCallback onSendCodePressed;

  const ForgotPasswordEmailWidget({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.isLoading,
    required this.onSendCodePressed,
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
            AppTextField(
              label: 'Email Address',
              hint: 'Enter your email...',
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(
                Icons.email_rounded,
                color: ColorManager.black,
              ),
              validator: ValidationUtils.validateEmail,
            ),
            const SizedBox(height: SpacingManager.xxl),
            AppAnimatedLoadingButton(
              text: 'Send Verification Code',
              isLoading: isLoading,
              loadingWidth: 180.0,
              onPressed: onSendCodePressed,
            ),
          ],
        ),
      ),
    );
  }
}
