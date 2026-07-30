import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../player/presentation/providers/player_provider.dart';
import '../../domain/models/lyrics_mode.dart';
import '../providers/lyrics_provider.dart';
import '../widgets/lyrics_controls_bar.dart';
import '../widgets/track_meaning_card.dart';
import '../widgets/karaoke_overlay_widget.dart';

class LyricsScreen extends ConsumerStatefulWidget {
  const LyricsScreen({super.key});

  @override
  ConsumerState<LyricsScreen> createState() => _LyricsScreenState();
}

class _LyricsScreenState extends ConsumerState<LyricsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToActiveIndex(int index, int total) {
    if (!_scrollController.hasClients || total == 0) return;
    final targetOffset = (index * 72.0).clamp(0.0, _scrollController.position.maxScrollExtent);
    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final playerState = ref.watch(playerProvider);
    final lyricsState = ref.watch(lyricsProvider);
    final song = playerState.currentSong;

    // Trigger auto scroll when active index changes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (lyricsState.autoScroll && lyricsState.lyrics.isNotEmpty) {
        _scrollToActiveIndex(lyricsState.activeIndex, lyricsState.lyrics.length);
      }
    });

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 32),
            onPressed: () => context.pop(),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'LIVE SYNC',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.primaryNeon,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.more_horiz),
              onPressed: () {},
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mini Track Info Card
                GlassContainer(
                  padding: const EdgeInsets.all(12),
                  borderRadius: 20,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CachedNetworkImage(
                          imageUrl: song?.albumArtUrl ?? 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=300&q=80',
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
                              song?.title ?? 'Midnight Genesis',
                              style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              song?.artist ?? 'The Midnight Riders',
                              style: AppTypography.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Lyrics Control Bar Toolbar (Original, Translation, Roman Hindi, Meaning, Karaoke)
                const LyricsControlsBar(),
                const SizedBox(height: 20),

                // Main Dynamic Content Area
                Expanded(
                  child: lyricsState.mode == LyricsMode.meaning
                      ? SingleChildScrollView(
                          child: TrackMeaningCard(
                            meaningText: lyricsState.trackMeaning ??
                                'This track explores themes of nocturnal reflection and urban synthwave atmosphere.',
                          ),
                        )
                      : lyricsState.mode == LyricsMode.karaoke
                          ? Center(
                              child: KaraokeOverlayWidget(
                                activeLyric: lyricsState.lyrics.isNotEmpty
                                    ? lyricsState.lyrics[lyricsState.activeIndex].text
                                    : 'We\'re chasing shadows in the dark',
                              ),
                            )
                          : ListView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.symmetric(vertical: 40),
                              itemCount: lyricsState.lyrics.length,
                              itemBuilder: (context, index) {
                                final line = lyricsState.lyrics[index];
                                final isHighlighted = index == lyricsState.activeIndex;

                                // Select text according to active mode
                                final displayContent = lyricsState.mode == LyricsMode.translation
                                    ? line.translation
                                    : lyricsState.mode == LyricsMode.romanHindi
                                        ? line.romanHindi
                                        : line.text;

                                return GestureDetector(
                                  onTap: () {
                                    ref.read(lyricsProvider.notifier).setActiveIndex(index);
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    child: AnimatedDefaultTextStyle(
                                      duration: const Duration(milliseconds: 300),
                                      style: TextStyle(
                                        fontSize: isHighlighted
                                            ? lyricsState.fontSize * 1.15
                                            : lyricsState.fontSize * 0.9,
                                        fontWeight: isHighlighted ? FontWeight.w800 : FontWeight.w600,
                                        color: isHighlighted
                                            ? AppColors.primaryNeon
                                            : AppColors.textMuted,
                                        shadows: isHighlighted
                                            ? [
                                                Shadow(
                                                  color: AppColors.primary.withValues(alpha: 0.8),
                                                  blurRadius: 20,
                                                )
                                              ]
                                            : null,
                                      ),
                                      child: Text(displayContent),
                                    ),
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
