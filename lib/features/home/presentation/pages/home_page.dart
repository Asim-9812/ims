import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/dimension_manager.dart';
import '../../../../core/managers/radius_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';
import '../../../../core/responsive/adaptive_layout.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_toast.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IMS Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () {
              AppToast.showInfo(
                context,
                'Architecture foundation is initialized and ready!',
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: AdaptiveLayout(
          compact: _buildContent(context),
          medium: _buildContent(context),
          expanded: _buildContent(context),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(SpacingManager.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(SpacingManager.xxl),
            decoration: const BoxDecoration(
              color: ColorManager.primary,
              borderRadius: RadiusManager.borderLarge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to IMS',
                  style: TypographyManager.getDisplaySmall(
                    color: ColorManager.white,
                  ),
                ),
                const SizedBox(height: SpacingManager.sm),
                Text(
                  'Clean Architecture, Riverpod 3, Dio, GoRouter, Hive CE, and Design System are successfully established.',
                  style: TypographyManager.getBodyMedium(
                    color: ColorManager.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: SpacingManager.xxl),

          Text(
            'System Demonstration',
            style: TypographyManager.getHeadlineMedium(
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: SpacingManager.md),

          // Reusable UI Showcase Card
          Card(
            color: ColorManager.cardLight,
            elevation: DimensionManager.elevationSmall,
            child: Padding(
              padding: const EdgeInsets.all(SpacingManager.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reusable Components & Feedback',
                    style: TypographyManager.getTitleLarge(),
                  ),
                  const SizedBox(height: SpacingManager.md),
                  Wrap(
                    spacing: SpacingManager.md,
                    runSpacing: SpacingManager.md,
                    children: [
                      AppButton(
                        text: 'Show Success Toast',
                        onPressed: () => AppToast.showSuccess(
                          context,
                          'Your changes have been saved successfully.',
                        ),
                      ),
                      AppButton.secondary(
                        text: 'Show Error Toast',
                        onPressed: () => AppToast.showError(
                          context,
                          'Unable to connect. Please check your internet connection.',
                        ),
                      ),
                      AppButton.outlined(
                        text: 'Show Warning',
                        onPressed: () => AppToast.showWarning(
                          context,
                          'Please complete all required fields before proceeding.',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
