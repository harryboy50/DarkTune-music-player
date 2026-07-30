import '../../domain/models/search_result_item.dart';
import '../../domain/models/trending_search_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<SearchResultItem>> search(String query, {SearchResultType? filter});
  Future<List<TrendingSearchModel>> fetchTrendingSearches();
}

class FakeSearchRemoteDataSource implements SearchRemoteDataSource {
  final List<SearchResultItem> _allItems = const [
    SearchResultItem(
      id: 'sr1',
      title: 'Midnight Synthesis',
      subtitle: 'Artist • 1.2M Followers',
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
      type: SearchResultType.artist,
    ),
    SearchResultItem(
      id: 'sr2',
      title: 'Neon Nights Vol. 3',
      subtitle: 'Album • Synthwave Collective',
      imageUrl: 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=500&q=80',
      type: SearchResultType.album,
    ),
    SearchResultItem(
      id: 'sr3',
      title: 'Lo-Fi Study Beats',
      subtitle: 'Playlist • DarkTune Curated',
      imageUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80',
      type: SearchResultType.playlist,
    ),
    SearchResultItem(
      id: 'sr4',
      title: 'Obsidian Nocturne',
      subtitle: 'Song • Dark Techno',
      imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500&q=80',
      type: SearchResultType.song,
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    ),
    SearchResultItem(
      id: 'sr5',
      title: 'Starlight Horizon',
      subtitle: 'Song • Astral Project',
      imageUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=500&q=80',
      type: SearchResultType.song,
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    ),
  ];

  @override
  Future<List<SearchResultItem>> search(String query, {SearchResultType? filter}) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final q = query.toLowerCase().trim();

    return _allItems.where((item) {
      final matchesQuery = q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q);
      final matchesFilter = filter == null || item.type == filter;
      return matchesQuery && matchesFilter;
    }).toList();
  }

  @override
  Future<List<TrendingSearchModel>> fetchTrendingSearches() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const [
      TrendingSearchModel(rank: 1, title: 'Midnight Synthesis', category: 'Artist'),
      TrendingSearchModel(rank: 2, title: 'Neon Nights Vol. 3', category: 'Album'),
      TrendingSearchModel(rank: 3, title: 'Lo-Fi Study Beats', category: 'Playlist'),
    ];
  }
}
