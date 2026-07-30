import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';

class KaraokeOverlayWidget extends StatelessWidget {
  final String activeLyric;

  const KaraokeOverlayWidget({
    super.key,
    required this.activeLyric,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: 24,
      hasGlow: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.mic_external_on_rounded, color: AppColors.primary, size: 28),
              const SizedBox(width: 8),
              Text(
                'KARAOKE SING-ALONG',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.primaryNeon,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            activeLyric,
            textAlign: TextAlign.center,
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.primaryNeon,
              fontWeight: FontWeight.w800,
              shadows: [
                Shadow(
                  color: AppColors.primary.withValues(alpha: 0.8),
                  blurRadius: 20,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
