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
import '../providers/splash_provider.dart';

class PauseAndAccelerateCurve extends Curve {
  const PauseAndAccelerateCurve();

  @override
  double transformInternal(double t) {
    // Fast initial progress to 1/3 (0.33) in first 30% of time
    if (t <= 0.3) {
      return (t / 0.3) * 0.33;
    }
    // Pause / slow creep around 1/3 (0.33 to 0.38) between 30% and 60% of time
    else if (t <= 0.6) {
      return 0.33 + ((t - 0.3) / 0.3) * 0.05;
    }
    // Speed up rapidly from 0.38 to 1.0 in the remaining 40% of time
    else {
      return 0.38 + ((t - 0.6) / 0.4) * 0.62;
    }
  }
}

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashInitializationProvider, (previous, next) {
      if (next.hasValue && next.value == true) {
        context.goNamed(RouteNames.login);
      }
    });

    const double splashElementWidth = 100.0;

    return Scaffold(
      backgroundColor: ColorManager.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(SpacingManager.xxl),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                // App Logo with Hero tag for smooth transition to login page
                Hero(
                  tag: 'app_logo',
                  child: SizedBox(
                    width: splashElementWidth,
                    height: splashElementWidth,
                    child: Image.asset(
                      AssetManager.logoFav,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Container(
                        decoration: const BoxDecoration(
                          color: ColorManager.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            'IMS',
                            style: TypographyManager.getTitleLarge(
                              color: ColorManager.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: SpacingManager.xxl),
                // Loading bar: same width as logo (100.0), uses PauseAndAccelerateCurve
                SizedBox(
                  width: splashElementWidth,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: 1.0),
                    duration: const Duration(seconds: 2),
                    curve: const PauseAndAccelerateCurve(),
                    builder: (context, value, child) {
                      return ClipRRect(
                        borderRadius: RadiusManager.borderSmall,
                        child: LinearProgressIndicator(
                          value: value,
                          backgroundColor: ColorManager.darkGrey,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            ColorManager.black,
                          ),
                          minHeight: 5.0,
                        ),
                      );
                    },
                  ),
                ),
                const Spacer(),
                // Bottom Attribution with Hero tag for smooth transition
                Hero(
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
                const SizedBox(height: SpacingManager.md),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
