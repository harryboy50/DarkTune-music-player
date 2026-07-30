import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../player/presentation/providers/player_provider.dart';
import '../providers/home_provider.dart';
import '../widgets/ai_mix_hero_card.dart';
import '../widgets/recently_played_card.dart';
import '../widgets/trending_item_tile.dart';
import '../widgets/popular_artist_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _moods = ['All', 'Chill', 'Workout', 'Lofi', 'Synthwave', 'Romantic', 'Party'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Sticky Responsive Top App Bar (Stitch Design)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => context.push('/profile'),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                              ),
                              child: const CircleAvatar(
                                radius: 20,
                                backgroundImage: CachedNetworkImageProvider(
                                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&q=80',
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Good Morning',
                                style: AppTypography.headlineMedium.copyWith(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 26),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings_outlined, color: AppColors.textPrimary, size: 26),
                            onPressed: () => context.push('/settings'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Mood & Genre Radio Selector Bar
              SliverToBoxAdapter(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: _moods.map((mood) {
                      final isSelected = homeState.activeMood == mood;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GlassContainer(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          borderRadius: 20,
                          hasGlow: isSelected,
                          onTap: () {
                            ref.read(homeProvider.notifier).selectMood(mood);
                          },
                          child: Text(
                            mood == 'All' ? '✨ All Mixes' : '$mood Vibe',
                            style: AppTypography.labelSmall.copyWith(
                              color: isSelected ? AppColors.primaryNeon : AppColors.textSecondary,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              // Main Body Content Sections
              SliverPadding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 120),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // 1. AI Mix Hero Banner
                    AIMixHeroCard(
                      onPlayPressed: () {
                        if (homeState.recentlyPlayed.isNotEmpty) {
                          ref.read(playerProvider.notifier).playSong(homeState.recentlyPlayed.first);
                        }
                      },
                    ),
                    const SizedBox(height: 36),

                    // 2. Recently Played Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recently Played',
                          style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'See All',
                            style: AppTypography.labelSmall.copyWith(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 220,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: homeState.recentlyPlayed.length,
                        separatorBuilder: (context, index) => const SizedBox(width: 16),
                        itemBuilder: (context, index) {
                          final song = homeState.recentlyPlayed[index];
                          return RecentlyPlayedCard(
                            song: song,
                            onTap: () {
                              ref.read(playerProvider.notifier).playSong(song);
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 36),

                    // 3. Trending Now Section (Live Mood Streams)
                    Text(
                      homeState.activeMood == 'All' ? 'Trending Now' : '${homeState.activeMood} Playlist Radio',
                      style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > 700;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: isWide ? 2 : 1,
                            mainAxisExtent: 84,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: homeState.trendingNow.length,
                          itemBuilder: (context, index) {
                            final song = homeState.trendingNow[index];
                            return TrendingItemTile(
                              song: song,
                              onTap: () {
                                ref.read(playerProvider.notifier).playSong(song);
                              },
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 36),

                    // 4. Popular Artists Section
                    Text(
                      'Popular Artists',
                      style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 140,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: homeState.popularArtists.length,
                        separatorBuilder: (context, index) => const SizedBox(width: 20),
                        itemBuilder: (context, index) {
                          final artist = homeState.popularArtists[index];
                          return PopularArtistCard(
                            artist: artist,
                            onTap: () {},
                          );
                        },
                      ),
                    ),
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
