import '../../../../core/api/live_music_api_service.dart';
import '../../domain/models/search_result_item.dart';
import '../../domain/models/trending_search_model.dart';
import '../../domain/repositories/search_repository.dart';
import '../datasources/search_remote_datasource.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;
  final LiveMusicApiService _liveApiService = LiveMusicApiService();
  final List<String> _recentSearches = ['Midnight Drive', 'Synthwave', 'Arijit Singh', 'Starboy'];

  SearchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SearchResultItem>> search(String query, {SearchResultType? filter}) async {
    if (query.trim().isEmpty) {
      return await remoteDataSource.search('', filter: filter);
    }

    final liveSongs = await _liveApiService.searchSongs(query);
    if (liveSongs.isNotEmpty) {
      final items = liveSongs.map((song) {
        return SearchResultItem(
          id: song.id,
          title: song.title,
          subtitle: '${song.artist} • ${song.album}',
          imageUrl: song.albumArtUrl,
          audioUrl: song.audioUrl,
          type: SearchResultType.song,
        );
      }).toList();

      if (filter != null) {
        return items.where((i) => i.type == filter).toList();
      }
      return items;
    }

    return await remoteDataSource.search(query, filter: filter);
  }

  @override
  Future<List<TrendingSearchModel>> getTrendingSearches() async {
    return await remoteDataSource.fetchTrendingSearches();
  }

  @override
  Future<List<String>> getRecentSearches() async {
    return List.from(_recentSearches);
  }

  @override
  Future<void> addRecentSearch(String query) async {
    if (query.trim().isEmpty) return;
    _recentSearches.remove(query);
    _recentSearches.insert(0, query);
  }

  @override
  Future<void> clearRecentSearches() async {
    _recentSearches.clear();
  }
}
