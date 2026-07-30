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
import '../widgets/trending_search_tile.dart';
import '../widgets/category_browse_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _categories = const [
    {
      'title': 'Moods',
      'imageUrl': 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=500&q=80',
    },
    {
      'title': 'Pop',
      'imageUrl': 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80',
    },
    {
      'title': 'Electronic',
      'imageUrl': 'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=500&q=80',
    },
    {
      'title': 'Hip-Hop',
      'imageUrl': 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=500&q=80',
    },
    {
      'title': 'Jazz',
      'imageUrl': 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500&q=80',
    },
    {
      'title': 'New Releases',
      'imageUrl': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80',
    },
  ];

  void _openVoiceSearch() {
    showDialog(
      context: context,
      builder: (context) => VoiceSearchDialog(
        onQueryRecognized: (recognizedQuery) {
          _searchController.text = recognizedQuery;
          ref.read(searchProvider.notifier).setQuery(recognizedQuery);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Search',
                  style: AppTypography.headlineLarge.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Glassmorphic Animated Search Bar Input
                GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  borderRadius: 24,
                  hasGlow: _searchController.text.isNotEmpty,
                  child: Row(
                    children: [
                      const Icon(Icons.search_rounded, color: AppColors.primary, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (val) {
                            ref.read(searchProvider.notifier).setQuery(val);
                          },
                          onSubmitted: (val) {
                            ref.read(searchProvider.notifier).addRecent(val);
                          },
                          style: AppTypography.bodyLarge.copyWith(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Search artists, songs, or lyrics',
                            hintStyle: AppTypography.bodyMedium,
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
                          onPressed: () {
                            _searchController.clear();
                            ref.read(searchProvider.notifier).setQuery('');
                          },
                        )
                      else
                        IconButton(
                          icon: const Icon(Icons.mic_rounded, color: AppColors.primary),
                          onPressed: _openVoiceSearch,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Category Filter Chips Bar (All, Songs, Artists, Albums, Playlists)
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

                // Conditional Views: Explore Overview vs Dynamic Search Results
                Expanded(
                  child: searchState.query.isEmpty
                      ? ListView(
                          children: [
                            // Recent Searches Chips
                            if (searchState.recentSearches.isNotEmpty) ...[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Recent Searches',
                                    style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      ref.read(searchProvider.notifier).clearRecent();
                                    },
                                    child: Text(
                                      'Clear All',
                                      style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: searchState.recentSearches.map((recent) {
                                  return ActionChip(
                                    backgroundColor: AppColors.glassSurface,
                                    side: const BorderSide(color: AppColors.glassBorderLight),
                                    label: Text(recent, style: AppTypography.bodySmall.copyWith(color: Colors.white)),
                                    onPressed: () {
                                      _searchController.text = recent;
                                      ref.read(searchProvider.notifier).setQuery(recent);
                                    },
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 24),
                            ],

                            // Browse All Categories Grid
                            Text(
                              'Browse All',
                              style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisExtent: 100,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                              itemCount: _categories.length,
                              itemBuilder: (context, index) {
                                final cat = _categories[index];
                                return CategoryBrowseCard(
                                  title: cat['title']!,
                                  imageUrl: cat['imageUrl']!,
                                  onTap: () {
                                    _searchController.text = cat['title']!;
                                    ref.read(searchProvider.notifier).setQuery(cat['title']!);
                                  },
                                );
                              },
                            ),
                            const SizedBox(height: 32),

                            // Trending Searches Section
                            Text(
                              'Trending Searches',
                              style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: searchState.trendingSearches.length,
                              separatorBuilder: (context, index) => const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final item = searchState.trendingSearches[index];
                                return TrendingSearchTile(
                                  item: item,
                                  onTap: () {
                                    _searchController.text = item.title;
                                    ref.read(searchProvider.notifier).setQuery(item.title);
                                  },
                                );
                              },
                            ),
                            const SizedBox(height: 120),
                          ],
                        )
                      : ListView.builder(
                          itemCount: searchState.results.length,
                          itemBuilder: (context, index) {
                            final result = searchState.results[index];
                            return ListTile(
                              contentPadding: const EdgeInsets.symmetric(vertical: 4),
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
                              trailing: result.type == SearchResultType.song
                                  ? IconButton(
                                      icon: const Icon(Icons.play_circle_fill, color: AppColors.primary, size: 32),
                                      onPressed: () {
                                        if (result.audioUrl != null) {
                                          ref.read(playerProvider.notifier).playSong(
                                                SongModel(
                                                  id: result.id,
                                                  title: result.title,
                                                  artist: result.subtitle,
                                                  album: 'Single',
                                                  albumArtUrl: result.imageUrl,
                                                  audioUrl: result.audioUrl!,
                                                  duration: const Duration(minutes: 3),
                                                ),
                                              );
                                        }
                                      },
                                    )
                                  : const Icon(Icons.chevron_right, color: AppColors.textMuted),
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
