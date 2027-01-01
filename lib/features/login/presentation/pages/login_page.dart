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
import '../../../../core/widgets/app_toast.dart';
import '../providers/login_provider.dart';
import '../widgets/auth_footer_widget.dart';
import '../widgets/login_form_widget.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _loginFormKey = GlobalKey<LoginFormWidgetState>();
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
    if (_loginFormKey.currentState?.validateAndSave() ?? false) {
      final success = await ref
          .read(loginNotifierProvider.notifier)
          .login(
            email: _usernameController.text.trim(),
            password: _passwordController.text,
          );

      if (success && mounted) {
        AppToast.showSuccess(context, 'Login successful!');
        context.goNamed(RouteNames.dashboard);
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: SpacingManager.md),
              // Top Left Logo (Static, not faded)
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
              // Central content fades in smoothly
              FadeInUp(
                duration: const Duration(milliseconds: 700),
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
                    const SizedBox(height: SpacingManager.xxl),
                    LoginFormWidget(
                      key: _loginFormKey,
                      usernameController: _usernameController,
                      passwordController: _passwordController,
                      obscurePassword: _obscurePassword,
                      rememberMe: _rememberMe,
                      isLoading: loginState.isLoading,
                      onRememberMeChanged: (val) {
                        setState(() {
                          _rememberMe = val ?? false;
                        });
                      },
                      onTogglePasswordVisibility: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      onForgotPassword: () {
                        context.goNamed(RouteNames.forgotPassword);
                      },
                      onLoginPressed: _onLoginPressed,
                      onRequestDemo: () {
                        AppToast.showInfo(
                          context,
                          'Demo request submission coming soon.',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: SpacingManager.section),
              // Bottom Footer (Static, not faded)
              const AuthFooterWidget(),
              const SizedBox(height: SpacingManager.md),
            ],
          ),
        ),
      ),
    );
  }
}
