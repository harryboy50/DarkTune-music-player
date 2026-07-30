import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/search_result_item.dart';
import '../../domain/models/trending_search_model.dart';
import '../../domain/repositories/search_repository.dart';
import '../../data/datasources/search_remote_datasource.dart';
import '../../data/repositories/search_repository_impl.dart';

class SearchState {
  final String query;
  final SearchResultType? activeFilter;
  final List<SearchResultItem> results;
  final List<TrendingSearchModel> trendingSearches;
  final List<String> recentSearches;
  final bool isLoading;

  const SearchState({
    this.query = '',
    this.activeFilter,
    this.results = const [],
    this.trendingSearches = const [],
    this.recentSearches = const [],
    this.isLoading = false,
  });

  SearchState copyWith({
    String? query,
    SearchResultType? activeFilter,
    bool clearFilter = false,
    List<SearchResultItem>? results,
    List<TrendingSearchModel>? trendingSearches,
    List<String>? recentSearches,
    bool? isLoading,
  }) {
    return SearchState(
      query: query ?? this.query,
      activeFilter: clearFilter ? null : (activeFilter ?? this.activeFilter),
      results: results ?? this.results,
      trendingSearches: trendingSearches ?? this.trendingSearches,
      recentSearches: recentSearches ?? this.recentSearches,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  final SearchRepository _repository;

  SearchNotifier(this._repository) : super(const SearchState()) {
    _initData();
  }

  Future<void> _initData() async {
    final trending = await _repository.getTrendingSearches();
    final recent = await _repository.getRecentSearches();
    state = state.copyWith(
      trendingSearches: trending,
      recentSearches: recent,
    );
  }

  Future<void> setQuery(String query) async {
    state = state.copyWith(query: query, isLoading: true);
    final results = await _repository.search(query, filter: state.activeFilter);
    state = state.copyWith(results: results, isLoading: false);
  }

  Future<void> setFilter(SearchResultType? filter) async {
    if (state.activeFilter == filter) {
      state = state.copyWith(clearFilter: true, isLoading: true);
    } else {
      state = state.copyWith(activeFilter: filter, isLoading: true);
    }
    final results = await _repository.search(state.query, filter: state.activeFilter);
    state = state.copyWith(results: results, isLoading: false);
  }

  Future<void> addRecent(String query) async {
    await _repository.addRecentSearch(query);
    final recent = await _repository.getRecentSearches();
    state = state.copyWith(recentSearches: recent);
  }

  Future<void> clearRecent() async {
    await _repository.clearRecentSearches();
    state = state.copyWith(recentSearches: []);
  }
}

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepositoryImpl(remoteDataSource: FakeSearchRemoteDataSource());
});

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  final repo = ref.watch(searchRepositoryProvider);
  return SearchNotifier(repo);
});
