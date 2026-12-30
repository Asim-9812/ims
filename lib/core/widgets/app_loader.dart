import 'package:flutter/material.dart';

import '../managers/color_manager.dart';

class AppLoader extends StatelessWidget {
  final Color color;
  final double size;
  final double strokeWidth;

  const AppLoader({
    super.key,
    this.color = ColorManager.primary,
    this.size = 24.0,
    this.strokeWidth = 2.5,
  });

  const AppLoader.small({
    super.key,
    this.color = ColorManager.primary,
    this.size = 16.0,
    this.strokeWidth = 2.0,
  });

  const AppLoader.large({
    super.key,
    this.color = ColorManager.primary,
    this.size = 40.0,
    this.strokeWidth = 3.5,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator.adaptive(
          strokeWidth: strokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    );
  }
}
