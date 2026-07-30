import '../../domain/models/search_result_item.dart';
import '../../domain/models/trending_search_model.dart';
import '../../domain/repositories/search_repository.dart';
import '../datasources/search_remote_datasource.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;
  final List<String> _recentSearches = ['Midnight Drive', 'Synthwave', 'Kavinsky'];

  SearchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SearchResultItem>> search(String query, {SearchResultType? filter}) async {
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
