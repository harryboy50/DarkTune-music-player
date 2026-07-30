import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/neon_button.dart';

class BackupRestoreSheet extends StatelessWidget {
  final VoidCallback onExport;
  final VoidCallback onImport;

  const BackupRestoreSheet({
    super.key,
    required this.onExport,
    required this.onImport,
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
          Text(
            'Library Backup & Restore',
            style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Export or restore your playlists, favorites, and custom equalizer settings.',
            style: AppTypography.bodySmall,
          ),
          const SizedBox(height: 24),
          NeonButton(
            label: 'Export Backup JSON',
            onPressed: () {
              onExport();
              Navigator.of(context).pop();
            },
          ),
          const SizedBox(height: 12),
          GlassContainer(
            padding: const EdgeInsets.symmetric(vertical: 14),
            borderRadius: 16,
            onTap: () {
              onImport();
              Navigator.of(context).pop();
            },
            child: Center(
              child: Text(
                'Restore From Backup File',
                style: AppTypography.titleMedium.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
