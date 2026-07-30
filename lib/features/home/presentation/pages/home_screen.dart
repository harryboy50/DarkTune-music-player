import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../player/presentation/providers/player_provider.dart';
import '../providers/home_provider.dart';
import '../widgets/ai_mix_hero_card.dart';
import '../widgets/recently_played_card.dart';
import '../widgets/trending_item_tile.dart';
import '../widgets/popular_artist_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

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

              // Main Body Content Sections
              SliverPadding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 12, bottom: 120),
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

                    // 3. Trending Now Section
                    Text(
                      'Trending Now',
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
                            mainAxisExtent: 88,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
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

                    // 4. Made For You Section
                    Text(
                      'Made For You',
                      style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 220,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: homeState.madeForYou.length,
                        separatorBuilder: (context, index) => const SizedBox(width: 16),
                        itemBuilder: (context, index) {
                          final song = homeState.madeForYou[index];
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

                    // 5. Popular Artists Section
                    Text(
                      'Popular Artists',
                      style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 130,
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
                    const SizedBox(height: 36),

                    // 6. Genres & Moods Grid Section
                    Text(
                      'Genres & Moods',
                      style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 72,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: homeState.genres.length,
                      itemBuilder: (context, index) {
                        final genre = homeState.genres[index];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [
                                genre.color.withValues(alpha: 0.6),
                                AppColors.surfaceContainerHigh,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            border: Border.all(color: AppColors.glassBorderLight),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              genre.title,
                              style: AppTypography.titleMedium.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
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
