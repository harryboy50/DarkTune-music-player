import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import '../../models/song_model.dart';

class DarkTuneAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final AudioPlayer _player = AudioPlayer();
  final _playlist = ConcatenatingAudioSource(children: []);

  DarkTuneAudioHandler() {
    _initPlayer();
  }

  AudioPlayer get player => _player;

  void _initPlayer() {
    _player.playbackEventStream.listen((event) {
      final playing = _player.playing;
      playbackState.add(
        playbackState.value.copyWith(
          controls: [
            MediaControl.skipToPrevious,
            if (playing) MediaControl.pause else MediaControl.play,
            MediaControl.stop,
            MediaControl.skipToNext,
          ],
          systemActions: const {
            MediaAction.seek,
            MediaAction.seekForward,
            MediaAction.seekBackward,
          },
          androidCompactActionIndices: const [0, 1, 3],
          processingState: const {
            ProcessingState.idle: AudioProcessingState.idle,
            ProcessingState.loading: AudioProcessingState.loading,
            ProcessingState.buffering: AudioProcessingState.buffering,
            ProcessingState.ready: AudioProcessingState.ready,
            ProcessingState.completed: AudioProcessingState.completed,
          }[_player.processingState]!,
          playing: playing,
          updatePosition: _player.position,
          bufferedPosition: _player.bufferedPosition,
          speed: _player.speed,
          queueIndex: event.currentIndex,
        ),
      );
    });

    _player.currentIndexStream.listen((index) {
      if (index != null && queue.value.isNotEmpty && index < queue.value.length) {
        mediaItem.add(queue.value[index]);
      }
    });
  }

  Future<void> loadPlaylist(List<SongModel> songs, {int initialIndex = 0}) async {
    final mediaItems = songs.map((s) => MediaItem(
      id: s.id,
      title: s.title,
      artist: s.artist,
      album: s.album,
      artUri: Uri.parse(s.albumArtUrl),
      duration: s.duration,
      extras: {'audioUrl': s.audioUrl},
    )).toList();

    queue.add(mediaItems);

    final sources = mediaItems.map((item) {
      final url = item.extras?['audioUrl'] as String? ?? '';
      return AudioSource.uri(Uri.parse(url));
    }).toList();

    await _playlist.clear();
    await _playlist.addAll(sources);
    await _player.setAudioSource(_playlist, initialIndex: initialIndex);
  }

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> stop() => _player.stop();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> skipToNext() => _player.seekToNext();

  @override
  Future<void> skipToPrevious() => _player.seekToPrevious();

  @override
  Future<void> skipToQueueItem(int index) async {
    if (index >= 0 && index < queue.value.length) {
      await _player.seek(Duration.zero, index: index);
    }
  }

  @override
  Future<void> addQueueItem(MediaItem mediaItem) async {
    final currentQueue = queue.value;
    queue.add([...currentQueue, mediaItem]);
    final url = mediaItem.extras?['audioUrl'] as String? ?? '';
    await _playlist.add(AudioSource.uri(Uri.parse(url)));
  }

  @override
  Future<void> removeQueueItemAt(int index) async {
    final currentQueue = List<MediaItem>.from(queue.value);
    if (index >= 0 && index < currentQueue.length) {
      currentQueue.removeAt(index);
      queue.add(currentQueue);
      await _playlist.removeAt(index);
    }
  }
}
