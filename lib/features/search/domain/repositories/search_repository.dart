import '../models/search_result_item.dart';
import '../models/trending_search_model.dart';

abstract class SearchRepository {
  Future<List<SearchResultItem>> search(String query, {SearchResultType? filter});
  Future<List<TrendingSearchModel>> getTrendingSearches();
  Future<List<String>> getRecentSearches();
  Future<void> addRecentSearch(String query);
  Future<void> clearRecentSearches();
}
