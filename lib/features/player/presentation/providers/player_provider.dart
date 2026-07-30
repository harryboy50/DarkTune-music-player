import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../models/song_model.dart';
import '../../../../datasources/mock_music_data.dart';
import '../../../../core/audio/darktune_audio_handler.dart';
import '../../../../core/storage/favorites_storage.dart';
import '../../../../core/storage/downloads_storage.dart';
import '../../domain/models/repeat_mode.dart';
import '../../domain/models/audio_quality.dart';

class PlayerState {
  final SongModel? currentSong;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final List<SongModel> queue;
  final int currentIndex;
  final bool isShuffle;
  final AudioRepeatMode repeatMode;
  final int? sleepTimerMinutes;
  final AudioQuality audioQuality;

  const PlayerState({
    this.currentSong,
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.queue = const [],
    this.currentIndex = 0,
    this.isShuffle = false,
    this.repeatMode = AudioRepeatMode.off,
    this.sleepTimerMinutes,
    this.audioQuality = AudioQuality.flac,
  });

  PlayerState copyWith({
    SongModel? currentSong,
    bool? isPlaying,
    Duration? position,
    Duration? duration,
    List<SongModel>? queue,
    int? currentIndex,
    bool? isShuffle,
    AudioRepeatMode? repeatMode,
    int? sleepTimerMinutes,
    bool clearSleepTimer = false,
    AudioQuality? audioQuality,
  }) {
    return PlayerState(
      currentSong: currentSong ?? this.currentSong,
      isPlaying: isPlaying ?? this.isPlaying,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      queue: queue ?? this.queue,
      currentIndex: currentIndex ?? this.currentIndex,
      isShuffle: isShuffle ?? this.isShuffle,
      repeatMode: repeatMode ?? this.repeatMode,
      sleepTimerMinutes: clearSleepTimer ? null : (sleepTimerMinutes ?? this.sleepTimerMinutes),
      audioQuality: audioQuality ?? this.audioQuality,
    );
  }
}

class PlayerNotifier extends StateNotifier<PlayerState> {
  final DarkTuneAudioHandler _audioHandler = DarkTuneAudioHandler();

  PlayerNotifier() : super(PlayerState(queue: MockMusicData.sampleSongs)) {
    _initAudioListeners();
    if (MockMusicData.sampleSongs.isNotEmpty) {
      _audioHandler.loadPlaylist(MockMusicData.sampleSongs);
      loadSong(MockMusicData.sampleSongs.first);
    }
  }

  DarkTuneAudioHandler get audioHandler => _audioHandler;

  void _initAudioListeners() {
    _audioHandler.player.playerStateStream.listen((playerState) {
      state = state.copyWith(isPlaying: playerState.playing);
    });

    _audioHandler.player.positionStream.listen((pos) {
      state = state.copyWith(position: pos);
    });

    _audioHandler.player.durationStream.listen((dur) {
      if (dur != null) {
        state = state.copyWith(duration: dur);
      }
    });
  }

  Future<void> loadSong(SongModel song) async {
    final isFav = FavoritesStorage.isFavorite(song.id);
    final isDown = DownloadsStorage.isDownloaded(song.id);
    final updated = song.copyWith(isLiked: isFav, isDownloaded: isDown);

    state = state.copyWith(currentSong: updated);
    try {
      await _audioHandler.player.setUrl(song.audioUrl);
    } catch (_) {}
  }

  Future<void> playSong(SongModel song) async {
    await loadSong(song);
    await _audioHandler.play();
  }

  Future<void> togglePlayPause() async {
    if (state.isPlaying) {
      await _audioHandler.pause();
    } else {
      await _audioHandler.play();
    }
  }

  Future<void> seek(Duration position) async {
    await _audioHandler.seek(position);
  }

  void nextSong() {
    if (state.queue.isEmpty) return;
    final nextIdx = (state.currentIndex + 1) % state.queue.length;
    state = state.copyWith(currentIndex: nextIdx);
    playSong(state.queue[nextIdx]);
  }

  void previousSong() {
    if (state.queue.isEmpty) return;
    final prevIdx = (state.currentIndex - 1 + state.queue.length) % state.queue.length;
    state = state.copyWith(currentIndex: prevIdx);
    playSong(state.queue[prevIdx]);
  }

  void toggleShuffle() {
    state = state.copyWith(isShuffle: !state.isShuffle);
  }

  void cycleRepeatMode() {
    final nextMode = state.repeatMode == AudioRepeatMode.off
        ? AudioRepeatMode.all
        : state.repeatMode == AudioRepeatMode.all
            ? AudioRepeatMode.one
            : AudioRepeatMode.off;
    state = state.copyWith(repeatMode: nextMode);
  }

  Future<void> toggleFavorite() async {
    if (state.currentSong == null) return;
    await FavoritesStorage.toggleFavorite(state.currentSong!);
    final isFav = FavoritesStorage.isFavorite(state.currentSong!.id);
    final updated = state.currentSong!.copyWith(isLiked: isFav);
    state = state.copyWith(currentSong: updated);
  }

  Future<void> toggleDownload() async {
    if (state.currentSong == null) return;
    await DownloadsStorage.toggleDownload(state.currentSong!);
    final isDown = DownloadsStorage.isDownloaded(state.currentSong!.id);
    final updated = state.currentSong!.copyWith(isDownloaded: isDown);
    state = state.copyWith(currentSong: updated);
  }

  void setSleepTimer(int? minutes) {
    if (minutes == null) {
      state = state.copyWith(clearSleepTimer: true);
    } else {
      state = state.copyWith(sleepTimerMinutes: minutes);
    }
  }

  void setAudioQuality(AudioQuality quality) {
    state = state.copyWith(audioQuality: quality);
  }

  void reorderQueue(int oldIndex, int newIndex) {
    final updated = List<SongModel>.from(state.queue);
    final item = updated.removeAt(oldIndex);
    updated.insert(newIndex > oldIndex ? newIndex - 1 : newIndex, item);
    state = state.copyWith(queue: updated);
  }

  @override
  void dispose() {
    _audioHandler.stop();
    super.dispose();
  }
}

final playerProvider = StateNotifierProvider<PlayerNotifier, PlayerState>((ref) {
  return PlayerNotifier();
});

final audioHandlerProvider = Provider<DarkTuneAudioHandler>((ref) {
  return ref.watch(playerProvider.notifier).audioHandler;
});
