import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../models/song_model.dart';
import '../../../player/presentation/providers/player_provider.dart';
import '../../domain/models/search_result_item.dart';
import '../providers/search_provider.dart';
import '../widgets/voice_search_dialog.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  void _onSearch(String query) {
    ref.read(searchProvider.notifier).setQuery(query);
  }

  void _openVoiceSearch() {
    showDialog(
      context: context,
      builder: (context) => VoiceSearchDialog(
        onQueryRecognized: (spokenText) {
          _searchController.text = spokenText;
          _onSearch(spokenText);
        },
      ),
    );
  }

  void _playSearchResult(SearchResultItem result) {
    final audioUrl = result.audioUrl ?? 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';
    final song = SongModel(
      id: result.id,
      title: result.title,
      artist: result.subtitle.contains('•') ? result.subtitle.split('•').first.trim() : result.subtitle,
      album: result.subtitle.contains('•') ? result.subtitle.split('•').last.trim() : 'Single',
      albumArtUrl: result.imageUrl,
      audioUrl: audioUrl,
      duration: const Duration(minutes: 3),
    );
    ref.read(playerProvider.notifier).playSong(song);
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Animated Search Bar with Glassmorphic Design
                GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  borderRadius: 24,
                  child: Row(
                    children: [
                      const Icon(Icons.search_rounded, color: AppColors.primary, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: AppTypography.titleMedium.copyWith(color: AppColors.textPrimary),
                          decoration: InputDecoration(
                            hintText: 'Search songs, artists, or albums...',
                            hintStyle: AppTypography.bodySmall.copyWith(color: AppColors.textMuted),
                            border: InputBorder.none,
                          ),
                          onChanged: _onSearch,
                          onSubmitted: (query) {
                            ref.read(searchProvider.notifier).addRecent(query);
                          },
                        ),
                      ),
                      if (_searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear_rounded, color: AppColors.textMuted, size: 20),
                          onPressed: () {
                            _searchController.clear();
                            _onSearch('');
                          },
                        ),
                      IconButton(
                        icon: const Icon(Icons.mic_rounded, color: AppColors.primaryNeon, size: 22),
                        onPressed: _openVoiceSearch,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Filter Category Chips Toolbar
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(context, label: 'All', filter: null, activeFilter: searchState.activeFilter),
                      const SizedBox(width: 8),
                      _buildFilterChip(context, label: 'Songs', filter: SearchResultType.song, activeFilter: searchState.activeFilter),
                      const SizedBox(width: 8),
                      _buildFilterChip(context, label: 'Artists', filter: SearchResultType.artist, activeFilter: searchState.activeFilter),
                      const SizedBox(width: 8),
                      _buildFilterChip(context, label: 'Albums', filter: SearchResultType.album, activeFilter: searchState.activeFilter),
                      const SizedBox(width: 8),
                      _buildFilterChip(context, label: 'Playlists', filter: SearchResultType.playlist, activeFilter: searchState.activeFilter),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Search Results / Trending Suggestions Body
                Expanded(
                  child: searchState.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : searchState.query.isEmpty
                          ? ListView(
                              children: [
                                // Recent Searches Chips
                                if (searchState.recentSearches.isNotEmpty) ...[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Recent Searches', style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                      TextButton(
                                        onPressed: () => ref.read(searchProvider.notifier).clearRecent(),
                                        child: Text('Clear All', style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted)),
                                      ),
                                    ],
                                  ),
                                  Wrap(
                                    spacing: 8,
                                    children: searchState.recentSearches.map((recent) {
                                      return ActionChip(
                                        label: Text(recent, style: AppTypography.labelSmall.copyWith(fontSize: 11)),
                                        backgroundColor: AppColors.glassSurface,
                                        side: const BorderSide(color: AppColors.glassBorderLight),
                                        onPressed: () {
                                          _searchController.text = recent;
                                          _onSearch(recent);
                                        },
                                      );
                                    }).toList(),
                                  ),
                                  const SizedBox(height: 28),
                                ],

                                // Trending Searches Grid
                                Text('Trending Searches', style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 12),
                                ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: searchState.trendingSearches.length,
                                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                                  itemBuilder: (context, index) {
                                    final item = searchState.trendingSearches[index];
                                    return GlassContainer(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                      borderRadius: 16,
                                      onTap: () {
                                        _searchController.text = item.title;
                                        _onSearch(item.title);
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text('#${item.rank}', style: AppTypography.titleMedium.copyWith(color: AppColors.primaryNeon, fontWeight: FontWeight.bold)),
                                              const SizedBox(width: 16),
                                              Text(item.title, style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                            ],
                                          ),
                                          const Icon(Icons.north_west_rounded, color: AppColors.textMuted, size: 18),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            )
                          : ListView.separated(
                              itemCount: searchState.results.length,
                              separatorBuilder: (context, index) => const Divider(color: AppColors.glassBorderLight, height: 16),
                              itemBuilder: (context, index) {
                                final result = searchState.results[index];
                                return ListTile(
                                  contentPadding: const EdgeInsets.symmetric(vertical: 4),
                                  onTap: () => _playSearchResult(result),
                                  leading: ClipRRect(
                                    borderRadius: BorderRadius.circular(result.type == SearchResultType.artist ? 24 : 8),
                                    child: CachedNetworkImage(
                                      imageUrl: result.imageUrl,
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  title: Text(
                                    result.title,
                                    style: AppTypography.titleMedium.copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                                  ),
                                  subtitle: Text(
                                    result.subtitle,
                                    style: AppTypography.bodySmall,
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.play_circle_fill, color: AppColors.primary, size: 36),
                                    onPressed: () => _playSearchResult(result),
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

  Widget _buildFilterChip(
    BuildContext context, {
    required String label,
    required SearchResultType? filter,
    required SearchResultType? activeFilter,
  }) {
    final isSelected = activeFilter == filter;

    return ChoiceChip(
      selected: isSelected,
      label: Text(
        label,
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
      onSelected: (_) {
        ref.read(searchProvider.notifier).setFilter(filter);
      },
    );
  }
}
