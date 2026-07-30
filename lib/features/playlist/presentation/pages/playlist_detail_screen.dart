import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../player/presentation/providers/player_provider.dart';
import '../../domain/models/playlist_sort_option.dart';
import '../providers/playlist_provider.dart';
import '../widgets/edit_playlist_bottom_sheet.dart';
import '../widgets/collaborative_invite_sheet.dart';

class PlaylistDetailScreen extends ConsumerWidget {
  const PlaylistDetailScreen({super.key});

  void _openEditSheet(BuildContext context, WidgetRef ref, dynamic playlist) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => EditPlaylistBottomSheet(
        playlist: playlist,
        onSave: (title, desc) {
          ref.read(playlistProvider.notifier).updateMetadata(title, desc);
        },
      ),
    );
  }

  void _openCollaborativeSheet(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CollaborativeInviteSheet(playlistTitle: title),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistState = ref.watch(playlistProvider);
    final playlist = playlistState.playlist;

    if (playlist == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final songs = playlistState.filteredAndSortedSongs;

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.pop(),
          ),
          actions: [
            IconButton(
              icon: Icon(
                playlist.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                color: playlist.isPinned ? AppColors.primaryNeon : AppColors.textMuted,
              ),
              onPressed: () => ref.read(playlistProvider.notifier).togglePin(),
            ),
            IconButton(
              icon: const Icon(Icons.person_add_outlined),
              onPressed: () => _openCollaborativeSheet(context, playlist.title),
            ),
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _openEditSheet(context, ref, playlist),
            ),
          ],
        ),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Playlist Cover & Metadata Header Banner
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Column(
                    children: [
                      GlassContainer(
                        padding: const EdgeInsets.all(8),
                        borderRadius: 24,
                        hasGlow: true,
                        width: 180,
                        height: 180,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: CachedNetworkImage(
                            imageUrl: playlist.coverUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        playlist.title,
                        textAlign: TextAlign.center,
                        style: AppTypography.headlineMedium.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        playlist.description,
                        textAlign: TextAlign.center,
                        style: AppTypography.bodySmall,
                      ),
                      const SizedBox(height: 12),

                      // Badges & Collaborators Bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GlassContainer(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            borderRadius: 12,
                            child: Row(
                              children: [
                                Icon(
                                  playlist.isPrivate ? Icons.lock_outline : Icons.public_rounded,
                                  size: 12,
                                  color: AppColors.primaryNeon,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  playlist.isPrivate ? 'Private' : 'Public',
                                  style: AppTypography.labelSmall.copyWith(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          GlassContainer(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            borderRadius: 12,
                            child: Text(
                              '${playlist.songs.length} tracks',
                              style: AppTypography.labelSmall.copyWith(fontSize: 10),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Play & Shuffle Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                gradient: AppColors.primaryGradient,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(alpha: 0.5),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: TextButton.icon(
                                icon: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
                                label: Text(
                                  'Play All',
                                  style: AppTypography.titleMedium.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                                onPressed: () {
                                  if (songs.isNotEmpty) {
                                    ref.read(playerProvider.notifier).playSong(songs.first);
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          GlassContainer(
                            padding: const EdgeInsets.all(12),
                            borderRadius: 24,
                            onTap: () {
                              ref.read(playerProvider.notifier).toggleShuffle();
                              if (songs.isNotEmpty) {
                                ref.read(playerProvider.notifier).playSong(songs.first);
                              }
                            },
                            child: const Icon(Icons.shuffle, color: AppColors.primary, size: 24),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Track Filter Input & Sort Dropdown Selector
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: GlassContainer(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                          borderRadius: 16,
                          child: TextField(
                            onChanged: (val) => ref.read(playlistProvider.notifier).setSearchQuery(val),
                            style: AppTypography.bodyMedium.copyWith(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Filter tracks...',
                              hintStyle: AppTypography.bodyMedium,
                              border: InputBorder.none,
                              icon: const Icon(Icons.search, size: 18, color: AppColors.textMuted),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Sort Option Popup Dropdown
                      PopupMenuButton<PlaylistSortOption>(
                        icon: const Icon(Icons.sort_rounded, color: AppColors.primary),
                        onSelected: (opt) => ref.read(playlistProvider.notifier).setSortOption(opt),
                        itemBuilder: (context) => PlaylistSortOption.values.map((opt) {
                          return PopupMenuItem(
                            value: opt,
                            child: Text(opt.label, style: AppTypography.bodyMedium),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              // Filtered Track List
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final song = songs[index];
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
                        subtitle: Text(song.artist, style: AppTypography.bodySmall),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: AppColors.textMuted, size: 20),
                          onPressed: () => ref.read(playlistProvider.notifier).removeSong(song.id),
                        ),
                        onTap: () => ref.read(playerProvider.notifier).playSong(song),
                      );
                    },
                    childCount: songs.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
