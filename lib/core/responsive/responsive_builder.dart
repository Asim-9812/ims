import 'package:flutter/material.dart';

import 'breakpoints.dart';
import 'device_type.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
    DeviceType deviceType,
  )
  builder;

  const ResponsiveBuilder({super.key, required this.builder});

  static DeviceType getDeviceType(double width) {
    if (width >= Breakpoints.largeMin || width >= Breakpoints.expandedMin) {
      return DeviceType.desktop;
    } else if (width >= Breakpoints.mediumMin) {
      return DeviceType.tablet;
    }
    return DeviceType.mobile;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final deviceType = getDeviceType(constraints.maxWidth);
        return builder(context, constraints, deviceType);
      },
    );
  }
}
