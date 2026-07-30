import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/repeat_mode.dart';
import '../providers/player_provider.dart';
import '../widgets/album_rotation_card.dart';
import '../widgets/sleep_timer_bottom_sheet.dart';
import '../widgets/audio_quality_sheet.dart';
import '../widgets/queue_bottom_sheet.dart';
import '../widgets/share_track_sheet.dart';

class PlayerScreen extends ConsumerWidget {
  const PlayerScreen({super.key});

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  void _openSleepTimer(BuildContext context, WidgetRef ref, int? current) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => SleepTimerBottomSheet(
        currentMinutes: current,
        onSelect: (min) => ref.read(playerProvider.notifier).setSleepTimer(min),
      ),
    );
  }

  void _openQualitySheet(BuildContext context, WidgetRef ref, dynamic current) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => AudioQualitySheet(
        currentQuality: current,
        onSelect: (q) => ref.read(playerProvider.notifier).setAudioQuality(q),
      ),
    );
  }

  void _openQueueSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const QueueBottomSheet(),
    );
  }

  void _openShareSheet(BuildContext context, dynamic song) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => ShareTrackSheet(song: song),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(playerProvider);
    final song = playerState.currentSong;

    if (song == null) {
      return const Scaffold(body: Center(child: Text('No song active')));
    }

    final progress = playerState.duration.inMilliseconds > 0
        ? (playerState.position.inMilliseconds / playerState.duration.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 32),
            onPressed: () => context.pop(),
          ),
          title: Column(
            children: [
              Text(
                'NOW PLAYING',
                style: AppTypography.labelSmall.copyWith(
                  fontSize: 10,
                  color: AppColors.primaryNeon,
                  letterSpacing: 2.0,
                ),
              ),
              Text(
                song.title,
                style: AppTypography.titleMedium.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined),
              onPressed: () => _openShareSheet(context, song),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () => _openQualitySheet(context, ref, playerState.audioQuality),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Rotating Album Frame Card
                AlbumRotationCard(
                  imageUrl: song.albumArtUrl,
                  isPlaying: playerState.isPlaying,
                ),

                // Track Metadata & Favorite Trigger
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            song.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.headlineSmall.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            song.artist,
                            style: AppTypography.titleMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        song.isLiked ? Icons.favorite : Icons.favorite_border,
                        color: song.isLiked ? AppColors.primary : AppColors.textMuted,
                        size: 28,
                      ),
                      onPressed: () => ref.read(playerProvider.notifier).toggleFavorite(),
                    ),
                  ],
                ),

                // Audio Quality & Sleep Timer Badge Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => _openQualitySheet(context, ref, playerState.audioQuality),
                      child: GlassContainer(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        borderRadius: 12,
                        child: Text(
                          playerState.audioQuality.name.toUpperCase(),
                          style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon, fontSize: 10),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _openSleepTimer(context, ref, playerState.sleepTimerMinutes),
                      child: GlassContainer(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        borderRadius: 12,
                        child: Row(
                          children: [
                            const Icon(Icons.timer_outlined, size: 12, color: AppColors.primary),
                            const SizedBox(width: 4),
                            Text(
                              playerState.sleepTimerMinutes != null
                                  ? '${playerState.sleepTimerMinutes}m'
                                  : 'Sleep Timer',
                              style: AppTypography.labelSmall.copyWith(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Interactive Audio Progress Seekbar
                Column(
                  children: [
                    SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 4,
                        activeTrackColor: AppColors.primary,
                        inactiveTrackColor: AppColors.glassBorderLight,
                        thumbColor: Colors.white,
                        overlayColor: AppColors.primary.withValues(alpha: 0.2),
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                      ),
                      child: Slider(
                        value: progress,
                        onChanged: (val) {
                          final newPos = Duration(
                            milliseconds: (val * playerState.duration.inMilliseconds).toInt(),
                          );
                          ref.read(playerProvider.notifier).seek(newPos);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDuration(playerState.position),
                            style: AppTypography.labelSmall,
                          ),
                          Text(
                            _formatDuration(playerState.duration),
                            style: AppTypography.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Primary Audio Controls (Shuffle, Prev, Play/Pause, Next, Repeat)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.shuffle,
                        color: playerState.isShuffle ? AppColors.primary : AppColors.textMuted,
                      ),
                      onPressed: () => ref.read(playerProvider.notifier).toggleShuffle(),
                    ),
                    IconButton(
                      icon: const Icon(Icons.skip_previous_rounded, size: 38, color: Colors.white),
                      onPressed: () => ref.read(playerProvider.notifier).previousSong(),
                    ),
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.primaryGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.6),
                            blurRadius: 28,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(
                          playerState.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          size: 40,
                          color: Colors.white,
                        ),
                        onPressed: () => ref.read(playerProvider.notifier).togglePlayPause(),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.skip_next_rounded, size: 38, color: Colors.white),
                      onPressed: () => ref.read(playerProvider.notifier).nextSong(),
                    ),
                    IconButton(
                      icon: Icon(
                        playerState.repeatMode == AudioRepeatMode.one
                            ? Icons.repeat_one
                            : Icons.repeat,
                        color: playerState.repeatMode != AudioRepeatMode.off ? AppColors.primary : AppColors.textMuted,
                      ),
                      onPressed: () => ref.read(playerProvider.notifier).cycleRepeatMode(),
                    ),
                  ],
                ),

                // Bottom Action Buttons (Lyrics & Up Next Queue)
                Row(
                  children: [
                    Expanded(
                      child: GlassContainer(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        borderRadius: 16,
                        onTap: () => context.push('/lyrics'),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.lyrics_outlined, color: AppColors.primary, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'LYRICS',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GlassContainer(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        borderRadius: 16,
                        onTap: () => _openQueueSheet(context),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.queue_music_rounded, color: AppColors.primary, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'UP NEXT',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
