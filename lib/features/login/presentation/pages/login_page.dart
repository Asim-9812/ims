import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../core/managers/asset_manager.dart';
import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/font_manager.dart';
import '../../../../core/managers/radius_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';
import '../../../../core/utils/validation_utils.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../providers/login_provider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() async {
    if (_formKey.currentState?.validate() ?? false) {
      final success = await ref
          .read(loginNotifierProvider.notifier)
          .login(
            email: _usernameController.text.trim(),
            password: _passwordController.text,
          );

      if (success && mounted) {
        AppToast.showSuccess(context, 'Login successful!');
        context.goNamed(RouteNames.home);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginNotifierProvider);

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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: SpacingManager.md),
                // Top Left Logo with Hero tag using AssetManager.logoFav (reduced size)
                Hero(
                  tag: 'app_logo',
                  child: SizedBox(
                    width: 56.0,
                    height: 56.0,
                    child: Image.asset(
                      AssetManager.logoFav,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Container(
                        decoration: BoxDecoration(
                          color: ColorManager.primary,
                          borderRadius: RadiusManager.borderRounded,
                        ),
                        child: Center(
                          child: Text(
                            'IMS',
                            style: TypographyManager.getLabelLarge(
                              color: ColorManager.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: SpacingManager.xxl),
                FadeInDown(
                  duration: const Duration(milliseconds: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Login',
                        style:
                            TypographyManager.getDisplayMedium(
                              color: ColorManager.black,
                            ).copyWith(
                              fontWeight: FontManager.light, // Lighter weight
                              fontSize: 32.0,
                            ),
                      ),
                      const SizedBox(height: SpacingManager.xs),
                      Text(
                        'Sign in to IMS',
                        style: TypographyManager.getBodyLarge(
                          color: ColorManager.black,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: SpacingManager.xxl),
                FadeInUp(
                  duration: const Duration(milliseconds: 700),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Username field (filled black prefix icon)
                      AppTextField(
                        label: 'Username',
                        hint: 'Enter your username...',
                        controller: _usernameController,
                        prefixIcon: const Icon(
                          Icons.person_rounded,
                          color: ColorManager.black,
                        ),
                        validator: (val) => ValidationUtils.validateRequired(
                          val,
                          fieldName: 'Username',
                        ),
                      ),
                      const SizedBox(height: SpacingManager.xl),
                      // Password field header with Forgot Password link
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
                            onTap: () {
                              AppToast.showInfo(
                                context,
                                'Password recovery feature coming soon.',
                              );
                            },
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
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        prefixIcon: const Icon(
                          Icons.lock_rounded,
                          color: ColorManager.black,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ColorManager.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        validator: (val) =>
                            ValidationUtils.validatePassword(val, minLength: 6),
                      ),
                      const SizedBox(height: SpacingManager.sm),
                      // Remember me checkbox
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            activeColor: ColorManager.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: RadiusManager.borderSmall,
                            ),
                            onChanged: (val) {
                              setState(() {
                                _rememberMe = val ?? false;
                              });
                            },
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
                      // Global Reusable Animated Loading Button
                      AppAnimatedLoadingButton(
                        text: 'Sign in to Dashboard ↗',
                        isLoading: loginState.isLoading,
                        onPressed: _onLoginPressed,
                      ),
                      const SizedBox(height: SpacingManager.xl),
                      // Request for a demo link
                      Center(
                        child: TextButton(
                          onPressed: () {
                            AppToast.showInfo(
                              context,
                              'Demo request submission coming soon.',
                            );
                          },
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
                const SizedBox(height: SpacingManager.section),
                // Bottom Attribution (by Codeinfinity & v 1.0.0 placed at bottom)
                FadeIn(
                  duration: const Duration(milliseconds: 900),
                  child: Center(
                    child: Hero(
                      tag: 'footer_attribution',
                      child: Material(
                        color: Colors.transparent,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'by ',
                                  style: TypographyManager.getBodySmall(
                                    color: ColorManager.black,
                                  ).copyWith(fontWeight: FontManager.thin),
                                ),
                                Text(
                                  'Codeinfinity',
                                  style: TypographyManager.getTitleMedium(
                                    color: ColorManager.black,
                                  ).copyWith(fontWeight: FontManager.thin),
                                ),
                              ],
                            ),
                            const SizedBox(height: SpacingManager.xxs),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'v ',
                                  style: TypographyManager.getBodySmall(
                                    color: ColorManager.black,
                                  ).copyWith(fontWeight: FontManager.thin),
                                ),
                                Text(
                                  '1.0.0',
                                  style: TypographyManager.getTitleMedium(
                                    color: ColorManager.black,
                                  ).copyWith(fontWeight: FontManager.thin),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: SpacingManager.md),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
