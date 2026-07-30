import 'package:flutter/material.dart';

enum DeviceScreenType { mobile, tablet, desktop }

class AdaptiveLayoutBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceScreenType screenType, Orientation orientation) builder;

  const AdaptiveLayoutBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final orientation = MediaQuery.of(context).orientation;
        final width = constraints.maxWidth;

        DeviceScreenType screenType;
        if (width >= 1000) {
          screenType = DeviceScreenType.desktop;
        } else if (width >= 600) {
          screenType = DeviceScreenType.tablet;
        } else {
          screenType = DeviceScreenType.mobile;
        }

        return builder(context, screenType, orientation);
      },
    );
  }
}
