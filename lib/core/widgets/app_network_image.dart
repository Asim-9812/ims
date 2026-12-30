import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import '../managers/dimension_manager.dart';
import '../managers/icon_manager.dart';
import '../managers/radius_manager.dart';
import 'app_loader.dart';

class AppNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveRadius = borderRadius ?? RadiusManager.borderMedium;

    if (imageUrl.isEmpty) {
      return _buildPlaceholder(effectiveRadius);
    }

    return ClipRRect(
      borderRadius: effectiveRadius,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => Container(
          width: width,
          height: height,
          color: ColorManager.lightGrey,
          child: const AppLoader.small(),
        ),
        errorWidget: (context, url, error) =>
            _buildPlaceholder(effectiveRadius),
      ),
    );
  }

  Widget _buildPlaceholder(BorderRadius radius) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: ColorManager.lightGrey,
        borderRadius: radius,
      ),
      child: const Center(
        child: Icon(
          IconManager.imagePlaceholder,
          color: ColorManager.grey,
          size: DimensionManager.iconLarge,
        ),
      ),
    );
  }
}
