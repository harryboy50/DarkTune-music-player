import '../../../../models/song_model.dart';
import '../models/audio_quality.dart';

abstract class PlayerRepository {
  Future<List<SongModel>> getQueue();
  Future<void> saveLikedStatus(String songId, bool isLiked);
  Future<void> saveDownloadedStatus(String songId, bool isDownloaded);
  Future<AudioQuality> getAudioQuality();
  Future<void> setAudioQuality(AudioQuality quality);
}
