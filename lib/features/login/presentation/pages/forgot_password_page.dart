import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

import '../../../../app/router/route_names.dart';
import '../../../../core/managers/asset_manager.dart';
import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/font_manager.dart';
import '../../../../core/managers/radius_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';
import '../../../../core/widgets/app_toast.dart';
import '../providers/forgot_password_provider.dart';
import '../widgets/auth_footer_widget.dart';
import '../widgets/forgot_password_email_widget.dart';
import '../widgets/forgot_password_reset_widget.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _emailFormKey = GlobalKey<FormState>();
  final _resetFormKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSendCodePressed() async {
    if (_emailFormKey.currentState?.validate() ?? false) {
      final success = await ref
          .read(forgotPasswordNotifierProvider.notifier)
          .verifyEmail(_emailController.text.trim());

      if (success && mounted) {
        AppToast.showSuccess(context, 'Verification code sent to your email.');
      }
    }
  }

  void _onResetPressed() async {
    if (_resetFormKey.currentState?.validate() ?? false) {
      final notifier = ref.read(forgotPasswordNotifierProvider.notifier);
      final success = await notifier.resetPassword(
        otp: _otpController.text,
        newPassword: _newPasswordController.text,
        confirmPassword: _confirmPasswordController.text,
      );

      if (success && mounted) {
        AppToast.showSuccess(
          context,
          'Password reset successful! Please sign in.',
        );
        context.goNamed(RouteNames.login);
      } else {
        final state = ref.read(forgotPasswordNotifierProvider);
        if (state.errorMessage != null && mounted) {
          AppToast.showError(context, state.errorMessage!);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(forgotPasswordNotifierProvider);

    // Pinput theme matching slick unfilled input style
    final defaultPinTheme = PinTheme(
      width: 48.0,
      height: 56.0,
      textStyle: TypographyManager.getHeadlineMedium(color: ColorManager.black),
      decoration: BoxDecoration(
        borderRadius: RadiusManager.borderMedium,
        border: Border.all(color: ColorManager.darkGrey),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        borderRadius: RadiusManager.borderMedium,
        border: Border.all(color: ColorManager.primary, width: 1.5),
      ),
    );

    return Scaffold(
      backgroundColor: ColorManager.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            SpacingManager.xxl,
            SpacingManager.xxl,
            SpacingManager.xxl,
            SpacingManager.section + 24.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: SpacingManager.md),
              // Top Left Logo with Hero tag (Static)
              Hero(
                tag: 'app_logo',
                child: SizedBox(
                  width: 56.0,
                  height: 56.0,
                  child: Image.asset(AssetManager.logoFav, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(height: SpacingManager.xxl),
              // Central content fades in smoothly
              FadeInUp(
                duration: const Duration(milliseconds: 700),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            color: ColorManager.black,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: () => context.goNamed(RouteNames.login),
                        ),
                        const SizedBox(width: SpacingManager.md),
                        Text(
                          'Forgot Password',
                          style:
                              TypographyManager.getDisplayMedium(
                                color: ColorManager.black,
                              ).copyWith(
                                fontWeight: FontManager.light,
                                fontSize: 28.0,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: SpacingManager.xs),
                    Text(
                      state.step == ForgotPasswordStep.enterEmail
                          ? 'Enter your email address to receive a verification code.'
                          : 'Enter the 6-digit code sent to ${state.email} and your new password.',
                      style: TypographyManager.getBodyMedium(
                        color: ColorManager.grey,
                      ),
                    ),
                    const SizedBox(height: SpacingManager.xxl),

                    // Step 1: Enter Email
                    if (state.step == ForgotPasswordStep.enterEmail)
                      ForgotPasswordEmailWidget(
                        formKey: _emailFormKey,
                        emailController: _emailController,
                        isLoading: state.isLoading,
                        onSendCodePressed: _onSendCodePressed,
                      ),

                    // Step 2: Verify OTP Pinput & New Passwords
                    if (state.step == ForgotPasswordStep.verifyOtpAndReset)
                      ForgotPasswordResetWidget(
                        formKey: _resetFormKey,
                        otpController: _otpController,
                        newPasswordController: _newPasswordController,
                        confirmPasswordController: _confirmPasswordController,
                        defaultPinTheme: defaultPinTheme,
                        focusedPinTheme: focusedPinTheme,
                        obscureNew: _obscureNew,
                        obscureConfirm: _obscureConfirm,
                        isLoading: state.isLoading,
                        onToggleNewVisibility: () {
                          setState(() {
                            _obscureNew = !_obscureNew;
                          });
                        },
                        onToggleConfirmVisibility: () {
                          setState(() {
                            _obscureConfirm = !_obscureConfirm;
                          });
                        },
                        onResetPressed: _onResetPressed,
                      ),
                  ],
                ),
              ),

              const SizedBox(height: SpacingManager.section),
              // Bottom Attribution (Static)
              const AuthFooterWidget(),
              const SizedBox(height: SpacingManager.md),
            ],
          ),
        ),
      ),
    );
  }
}
