import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SplitScreenView extends StatelessWidget {
  final Widget masterPanel;
  final Widget detailPanel;
  final double masterRatio;

  const SplitScreenView({
    super.key,
    required this.masterPanel,
    required this.detailPanel,
    this.masterRatio = 0.45,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left Master Panel (Playlist / Catalog / Search)
        Expanded(
          flex: (masterRatio * 100).toInt(),
          child: masterPanel,
        ),
        Container(
          width: 1,
          color: AppColors.glassBorderDark,
        ),
        // Right Detail Panel (Full Player / Live Synchronized Lyrics / Track Specs)
        Expanded(
          flex: ((1 - masterRatio) * 100).toInt(),
          child: detailPanel,
        ),
      ],
    );
  }
}
