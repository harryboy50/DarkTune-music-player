import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../player/presentation/providers/player_provider.dart';
import '../../domain/models/library_filter.dart';
import '../providers/library_provider.dart';
import '../widgets/liked_songs_hero_card.dart';
import '../widgets/playlist_tile_card.dart';
import '../widgets/folder_tile_card.dart';
import '../widgets/create_playlist_dialog.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  void _openCreateDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => CreatePlaylistDialog(
        onCreate: (name) => ref.read(libraryProvider.notifier).createFolder(name),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libraryState = ref.watch(libraryProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 90),
          child: FloatingActionButton(
            backgroundColor: AppColors.primary,
            shape: const CircleBorder(),
            elevation: 8,
            onPressed: () => _openCreateDialog(context, ref),
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 32),
          ),
        ),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Top Bar Header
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
                            child: const CircleAvatar(
                              radius: 20,
                              backgroundImage: CachedNetworkImageProvider(
                                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&q=80',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Your Library',
                            style: AppTypography.headlineMedium.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          // Offline Mode Filter Toggle Switch
                          Row(
                            children: [
                              Text(
                                'Offline',
                                style: AppTypography.labelSmall.copyWith(
                                  color: libraryState.isOfflineOnly ? AppColors.primaryNeon : AppColors.textMuted,
                                ),
                              ),
                              Switch(
                                value: libraryState.isOfflineOnly,
                                activeTrackColor: AppColors.primary,
                                onChanged: (_) => ref.read(libraryProvider.notifier).toggleOfflineOnly(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Filter Chips Toolbar
              SliverToBoxAdapter(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: LibraryFilter.values.map((filter) {
                      final isSelected = libraryState.activeFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          selected: isSelected,
                          label: Text(
                            filter.label,
                            style: AppTypography.labelSmall.copyWith(
                              color: isSelected ? Colors.white : AppColors.textSecondary,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          selectedColor: AppColors.primary,
                          backgroundColor: AppColors.glassSurface,
                          side: BorderSide(
                            color: isSelected ? AppColors.primary : AppColors.glassBorderLight,
                          ),
                          onSelected: (_) => ref.read(libraryProvider.notifier).setFilter(filter),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              // Main Body Content
              SliverPadding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 120),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // 1. Prominent Liked Songs Hero Banner (Shown when All, Playlists, or Downloads is active)
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.playlists ||
                        libraryState.activeFilter == LibraryFilter.downloads) ...[
                      LikedSongsHeroCard(
                        count: libraryState.likedSongs.length,
                        onPlayPressed: () {
                          if (libraryState.likedSongs.isNotEmpty) {
                            ref.read(playerProvider.notifier).playSong(libraryState.likedSongs.first);
                          }
                        },
                      ),
                      const SizedBox(height: 32),
                    ],

                    // 2. Playlists Section
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.playlists) ...[
                      Text('Playlists', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      PlaylistTileCard(
                        title: 'Night Drive Mix',
                        subtitle: 'Created by You • 42 tracks',
                        imageUrl: 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=500&q=80',
                        onTap: () {},
                      ),
                      const SizedBox(height: 12),
                      PlaylistTileCard(
                        title: 'Focus Flow',
                        subtitle: 'DarkTune Curated • 2h 15m',
                        imageUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80',
                        onTap: () {},
                      ),
                      const SizedBox(height: 32),
                    ],

                    // 3. Followed Artists Section
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.artists) ...[
                      Text('Followed Artists', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ...libraryState.followedArtists.map((artist) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              radius: 28,
                              backgroundImage: CachedNetworkImageProvider(artist.imageUrl),
                            ),
                            title: Text(artist.name, style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                            subtitle: Text('Artist • 1.2M Followers', style: AppTypography.bodySmall),
                            trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
                          ),
                        );
                      }),
                      const SizedBox(height: 24),
                    ],

                    // 4. Saved Albums Section
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.albums) ...[
                      Text('Saved Albums', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      PlaylistTileCard(
                        title: 'OutRun 2026',
                        subtitle: 'Album • Kavinsky',
                        imageUrl: 'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=500&q=80',
                        onTap: () {},
                      ),
                      const SizedBox(height: 32),
                    ],

                    // 5. Offline Downloads Section
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.downloads) ...[
                      Text('Offline Downloads', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      GlassContainer(
                        padding: const EdgeInsets.all(16),
                        borderRadius: 16,
                        child: Row(
                          children: [
                            const Icon(Icons.download_done_rounded, color: AppColors.primary, size: 36),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Downloaded Tracks (${libraryState.downloadedSongs.length})', style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('FLAC 24-bit / 192kHz • 1.2 GB', style: AppTypography.bodySmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],

                    // 6. Folders Section
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.folders) ...[
                      Text('Folders', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ...libraryState.folders.map((folder) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: FolderTileCard(
                            folder: folder,
                            onTap: () {},
                          ),
                        );
                      }),
                      const SizedBox(height: 24),
                    ],

                    // 7. Listening History Section
                    if (libraryState.activeFilter == LibraryFilter.all ||
                        libraryState.activeFilter == LibraryFilter.history) ...[
                      Text('Listening History', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ...libraryState.history.map((song) {
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(vertical: 4),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CachedNetworkImage(
                              imageUrl: song.albumArtUrl,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(song.title, style: AppTypography.titleMedium.copyWith(fontSize: 15, fontWeight: FontWeight.bold)),
                          subtitle: Text('Recently played • ${song.artist}', style: AppTypography.bodySmall),
                          trailing: IconButton(
                            icon: const Icon(Icons.play_circle_fill, color: AppColors.primary, size: 32),
                            onPressed: () => ref.read(playerProvider.notifier).playSong(song),
                          ),
                        );
                      }),
                    ],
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
