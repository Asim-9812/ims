import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/font_manager.dart';
import '../../../../core/managers/radius_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';
import '../../../../core/utils/validation_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

class LoginFormWidget extends StatefulWidget {
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final bool rememberMe;
  final bool isLoading;
  final ValueChanged<bool?> onRememberMeChanged;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onForgotPassword;
  final VoidCallback onLoginPressed;
  final VoidCallback onRequestDemo;

  const LoginFormWidget({
    super.key,
    required this.usernameController,
    required this.passwordController,
    required this.obscurePassword,
    required this.rememberMe,
    required this.isLoading,
    required this.onRememberMeChanged,
    required this.onTogglePasswordVisibility,
    required this.onForgotPassword,
    required this.onLoginPressed,
    required this.onRequestDemo,
  });

  @override
  State<LoginFormWidget> createState() => LoginFormWidgetState();
}

class LoginFormWidgetState extends State<LoginFormWidget> {
  final _formKey = GlobalKey<FormState>();

  bool validateAndSave() {
    return _formKey.currentState?.validate() ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 700),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              label: 'Username',
              hint: 'Enter your username...',
              controller: widget.usernameController,
              prefixIcon: const Icon(
                Icons.person_rounded,
                color: ColorManager.black,
              ),
              validator: (val) =>
                  ValidationUtils.validateRequired(val, fieldName: 'Username'),
            ),
            const SizedBox(height: SpacingManager.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Password',
                  style: TypographyManager.getLabelLarge(
                    color: ColorManager.black,
                  ),
                ),
                GestureDetector(
                  onTap: widget.onForgotPassword,
                  child: Text(
                    'Forgot password?',
                    style: TypographyManager.getLabelMedium(
                      color: ColorManager.primary,
                    ).copyWith(fontWeight: FontManager.semiBold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: SpacingManager.xs),
            AppTextField(
              hint: 'Enter your password...',
              controller: widget.passwordController,
              obscureText: widget.obscurePassword,
              prefixIcon: const Icon(
                Icons.lock_rounded,
                color: ColorManager.black,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  widget.obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: ColorManager.grey,
                ),
                onPressed: widget.onTogglePasswordVisibility,
              ),
              validator: (val) =>
                  ValidationUtils.validatePassword(val, minLength: 6),
            ),
            const SizedBox(height: SpacingManager.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Checkbox(
                  value: widget.rememberMe,
                  activeColor: ColorManager.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: RadiusManager.borderSmall,
                  ),
                  onChanged: widget.onRememberMeChanged,
                ),
                Text(
                  'Remember me',
                  style: TypographyManager.getBodySmall(
                    color: ColorManager.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: SpacingManager.lg),
            AppAnimatedLoadingButton(
              text: 'Sign in to Dashboard ↗',
              isLoading: widget.isLoading,
              onPressed: widget.onLoginPressed,
            ),
            const SizedBox(height: SpacingManager.xl),
            Center(
              child: TextButton(
                onPressed: widget.onRequestDemo,
                child: Text(
                  'Request for a demo ↗',
                  style: TypographyManager.getBodyMedium(
                    color: ColorManager.grey,
                  ).copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
