import 'package:flutter/material.dart';

import '../managers/dimension_manager.dart';
import 'responsive_builder.dart';

class AdaptiveLayout extends StatelessWidget {
  final Widget compact;
  final Widget? medium;
  final Widget? expanded;
  final double maxContentWidth;

  const AdaptiveLayout({
    super.key,
    required this.compact,
    this.medium,
    this.expanded,
    this.maxContentWidth = DimensionManager.maxContentWidth,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, constraints, deviceType) {
        Widget child = compact;

        if (constraints.maxWidth >= 840 && expanded != null) {
          child = expanded!;
        } else if (constraints.maxWidth >= 600 && medium != null) {
          child = medium!;
        }

        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: child,
          ),
        );
      },
    );
  }
}
