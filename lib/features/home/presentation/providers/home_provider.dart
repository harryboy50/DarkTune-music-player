import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../models/song_model.dart';
import '../../../../core/api/live_music_api_service.dart';
import '../../domain/models/artist_model.dart';
import '../../domain/models/genre_model.dart';
import '../../domain/repositories/home_repository.dart';
import '../../data/datasources/home_remote_datasource.dart';
import '../../data/repositories/home_repository_impl.dart';

class HomeState {
  final List<SongModel> recentlyPlayed;
  final List<SongModel> trendingNow;
  final List<SongModel> madeForYou;
  final List<ArtistModel> popularArtists;
  final List<GenreModel> genres;
  final String activeMood;
  final bool isLoading;

  const HomeState({
    this.recentlyPlayed = const [],
    this.trendingNow = const [],
    this.madeForYou = const [],
    this.popularArtists = const [],
    this.genres = const [],
    this.activeMood = 'All',
    this.isLoading = false,
  });

  HomeState copyWith({
    List<SongModel>? recentlyPlayed,
    List<SongModel>? trendingNow,
    List<SongModel>? madeForYou,
    List<ArtistModel>? popularArtists,
    List<GenreModel>? genres,
    String? activeMood,
    bool? isLoading,
  }) {
    return HomeState(
      recentlyPlayed: recentlyPlayed ?? this.recentlyPlayed,
      trendingNow: trendingNow ?? this.trendingNow,
      madeForYou: madeForYou ?? this.madeForYou,
      popularArtists: popularArtists ?? this.popularArtists,
      genres: genres ?? this.genres,
      activeMood: activeMood ?? this.activeMood,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class HomeNotifier extends StateNotifier<HomeState> {
  final HomeRepository _repository;
  final LiveMusicApiService _liveApiService = LiveMusicApiService();

  HomeNotifier(this._repository) : super(const HomeState()) {
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    state = state.copyWith(isLoading: true);
    final recentlyPlayed = await _repository.getRecentlyPlayed();
    final trendingNow = await _repository.getTrendingNow();
    final madeForYou = await _repository.getMadeForYou();
    final popularArtists = await _repository.getPopularArtists();
    final genres = await _repository.getGenres();

    state = state.copyWith(
      recentlyPlayed: recentlyPlayed,
      trendingNow: trendingNow,
      madeForYou: madeForYou,
      popularArtists: popularArtists,
      genres: genres,
      isLoading: false,
    );
  }

  Future<void> selectMood(String mood) async {
    if (mood == 'All') {
      state = state.copyWith(activeMood: 'All');
      return loadHomeData();
    }

    state = state.copyWith(activeMood: mood, isLoading: true);
    final moodSongs = await _liveApiService.getMoodSongs(mood);

    if (moodSongs.isNotEmpty) {
      state = state.copyWith(
        trendingNow: moodSongs,
        madeForYou: moodSongs.reversed.toList(),
        isLoading: false,
      );
    } else {
      state = state.copyWith(isLoading: false);
    }
  }
}

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(remoteDataSource: FakeHomeRemoteDataSource());
});

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return HomeNotifier(repository);
});
