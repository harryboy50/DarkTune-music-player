import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/download_status.dart';
import '../../domain/models/download_task_model.dart';

class DownloadTileCard extends StatelessWidget {
  final DownloadTaskModel task;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onRetry;

  const DownloadTileCard({
    super.key,
    required this.task,
    required this.onPause,
    required this.onResume,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final song = task.song;
    final downloadedMb = (task.bytesDownloaded / (1024 * 1024)).toStringAsFixed(1);
    final totalMb = (task.totalBytes / (1024 * 1024)).toStringAsFixed(1);

    return GlassContainer(
      padding: const EdgeInsets.all(12),
      borderRadius: 16,
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: song.albumArtUrl,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      song.artist,
                      style: AppTypography.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${task.quality.name.toUpperCase()} • $downloadedMb MB / $totalMb MB',
                      style: AppTypography.labelSmall.copyWith(fontSize: 10, color: AppColors.primaryNeon),
                    ),
                  ],
                ),
              ),

              // Action Trigger Button based on status
              if (task.status == DownloadStatus.downloading)
                IconButton(
                  icon: const Icon(Icons.pause_circle_filled_rounded, color: AppColors.primary, size: 36),
                  onPressed: onPause,
                )
              else if (task.status == DownloadStatus.paused)
                IconButton(
                  icon: const Icon(Icons.play_circle_fill_rounded, color: AppColors.primary, size: 36),
                  onPressed: onResume,
                )
              else if (task.status == DownloadStatus.failed)
                IconButton(
                  icon: const Icon(Icons.refresh_rounded, color: Colors.redAccent, size: 32),
                  onPressed: onRetry,
                )
              else if (task.status == DownloadStatus.completed)
                const Icon(Icons.check_circle_rounded, color: Colors.greenAccent, size: 28),
            ],
          ),

          if (task.status == DownloadStatus.downloading || task.status == DownloadStatus.paused) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: task.progress,
                minHeight: 4,
                backgroundColor: AppColors.glassBorderLight,
                valueColor: AlwaysStoppedAnimation<Color>(
                  task.status == DownloadStatus.paused ? AppColors.textMuted : AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
