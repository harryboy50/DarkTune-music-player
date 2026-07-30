import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../player/domain/models/audio_quality.dart';
import '../providers/downloads_provider.dart';
import '../widgets/storage_usage_card.dart';
import '../widgets/download_tile_card.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloadsState = ref.watch(downloadsProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.pop(),
          ),
          title: Text(
            'Downloads & Storage',
            style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // 1. Storage Usage Gauge Card
                    StorageUsageCard(
                      usedBytes: downloadsState.usedSpaceBytes,
                      totalBytes: downloadsState.totalSpaceBytes,
                      onClearCache: () => ref.read(downloadsProvider.notifier).clearCache(),
                    ),
                    const SizedBox(height: 20),

                    // 2. Download Preferences Settings Panel
                    GlassContainer(
                      padding: const EdgeInsets.all(16),
                      borderRadius: 20,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Download via Wi-Fi Only',
                                    style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    'Save cellular data usage',
                                    style: AppTypography.bodySmall,
                                  ),
                                ],
                              ),
                              Switch(
                                value: downloadsState.isWifiOnly,
                                activeTrackColor: AppColors.primary,
                                onChanged: (_) => ref.read(downloadsProvider.notifier).toggleWifiOnly(),
                              ),
                            ],
                          ),
                          const Divider(color: AppColors.glassBorderLight, height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Audio Download Quality',
                                style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                              ),
                              DropdownButton<AudioQuality>(
                                value: downloadsState.downloadQuality,
                                dropdownColor: AppColors.surfaceContainer,
                                underline: const SizedBox(),
                                style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                                items: AudioQuality.values.map((q) {
                                  return DropdownMenuItem(
                                    value: q,
                                    child: Text(q.name.toUpperCase()),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    ref.read(downloadsProvider.notifier).setDownloadQuality(val);
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // 3. Active Download Queue Section Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Download Queue (${downloadsState.tasks.length})',
                          style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (downloadsState.tasks.isNotEmpty)
                          Text(
                            'Active Downloads',
                            style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // 4. Download Queue Items List
                    if (downloadsState.tasks.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Text(
                            'No active audio downloads',
                            style: AppTypography.bodyMedium.copyWith(color: AppColors.textMuted),
                          ),
                        ),
                      )
                    else
                      ...downloadsState.tasks.map((task) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: DownloadTileCard(
                            task: task,
                            onPause: () => ref.read(downloadsProvider.notifier).pauseTask(task.id),
                            onResume: () => ref.read(downloadsProvider.notifier).resumeTask(task.id),
                            onRetry: () => ref.read(downloadsProvider.notifier).retryTask(task.id),
                          ),
                        );
                      }),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
