import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/lyric_line_model.dart';
import '../../domain/models/lyrics_mode.dart';
import '../../domain/repositories/lyrics_repository.dart';
import '../../data/datasources/lyrics_remote_datasource.dart';
import '../../data/repositories/lyrics_repository_impl.dart';

class LyricsState {
  final List<LyricLineModel> lyrics;
  final String? trackMeaning;
  final LyricsMode mode;
  final double fontSize;
  final int activeIndex;
  final bool autoScroll;
  final bool isLoading;

  const LyricsState({
    this.lyrics = const [],
    this.trackMeaning,
    this.mode = LyricsMode.original,
    this.fontSize = 24.0,
    this.activeIndex = 2,
    this.autoScroll = true,
    this.isLoading = false,
  });

  LyricsState copyWith({
    List<LyricLineModel>? lyrics,
    String? trackMeaning,
    LyricsMode? mode,
    double? fontSize,
    int? activeIndex,
    bool? autoScroll,
    bool? isLoading,
  }) {
    return LyricsState(
      lyrics: lyrics ?? this.lyrics,
      trackMeaning: trackMeaning ?? this.trackMeaning,
      mode: mode ?? this.mode,
      fontSize: fontSize ?? this.fontSize,
      activeIndex: activeIndex ?? this.activeIndex,
      autoScroll: autoScroll ?? this.autoScroll,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class LyricsNotifier extends StateNotifier<LyricsState> {
  final LyricsRepository _repository;

  LyricsNotifier(this._repository) : super(const LyricsState()) {
    loadLyrics('default_track');
  }

  Future<void> loadLyrics(String trackId) async {
    state = state.copyWith(isLoading: true);
    final lines = await _repository.getLyricsForTrack(trackId);
    final meaning = await _repository.getTrackMeaning(trackId);
    state = state.copyWith(
      lyrics: lines,
      trackMeaning: meaning,
      isLoading: false,
    );
  }

  void setMode(LyricsMode mode) {
    state = state.copyWith(mode: mode);
  }

  void setFontSize(double size) {
    state = state.copyWith(fontSize: size);
  }

  void setActiveIndex(int index) {
    state = state.copyWith(activeIndex: index);
  }

  void toggleAutoScroll() {
    state = state.copyWith(autoScroll: !state.autoScroll);
  }
}

final lyricsRepositoryProvider = Provider<LyricsRepository>((ref) {
  return LyricsRepositoryImpl(remoteDataSource: FakeLyricsRemoteDataSource());
});

final lyricsProvider = StateNotifierProvider<LyricsNotifier, LyricsState>((ref) {
  final repo = ref.watch(lyricsRepositoryProvider);
  return LyricsNotifier(repo);
});
