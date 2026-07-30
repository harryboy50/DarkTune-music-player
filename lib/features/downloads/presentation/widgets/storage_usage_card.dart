import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';

class StorageUsageCard extends StatelessWidget {
  final double usedBytes;
  final double totalBytes;
  final VoidCallback onClearCache;

  const StorageUsageCard({
    super.key,
    required this.usedBytes,
    required this.totalBytes,
    required this.onClearCache,
  });

  @override
  Widget build(BuildContext context) {
    final usedGb = (usedBytes / (1024 * 1024 * 1024)).toStringAsFixed(1);
    final totalGb = (totalBytes / (1024 * 1024 * 1024)).toStringAsFixed(0);
    final ratio = (usedBytes / totalBytes).clamp(0.0, 1.0);

    return GlassContainer(
      padding: const EdgeInsets.all(20),
      borderRadius: 20,
      hasGlow: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.sd_storage_rounded, color: AppColors.primary, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'Offline Storage Space',
                    style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              TextButton(
                onPressed: onClearCache,
                child: Text(
                  'Clear Cache',
                  style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Linear Progress Gauge Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: AppColors.glassBorderLight,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$usedGb GB used for FLAC audio',
                style: AppTypography.bodySmall,
              ),
              Text(
                '$totalGb GB available',
                style: AppTypography.bodySmall.copyWith(color: AppColors.textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
