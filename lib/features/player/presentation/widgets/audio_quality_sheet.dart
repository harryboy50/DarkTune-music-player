import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/audio_quality.dart';

class AudioQualitySheet extends StatelessWidget {
  final AudioQuality currentQuality;
  final Function(AudioQuality) onSelect;

  const AudioQualitySheet({
    super.key,
    required this.currentQuality,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: 28,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Audio Streaming Quality',
                style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
              ),
              const Icon(Icons.high_quality_outlined, color: AppColors.primary),
            ],
          ),
          const SizedBox(height: 16),
          ...AudioQuality.values.map((quality) {
            final isSelected = currentQuality == quality;
            return ListTile(
              title: Text(
                quality.label,
                style: AppTypography.titleMedium.copyWith(
                  color: isSelected ? AppColors.primaryNeon : AppColors.textPrimary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              subtitle: Text(
                quality == AudioQuality.flac ? 'Studio Master Lossless' : 'Compressed Audio Stream',
                style: AppTypography.bodySmall,
              ),
              trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
              onTap: () {
                onSelect(quality);
                Navigator.of(context).pop();
              },
            );
          }),
        ],
      ),
    );
  }
}
