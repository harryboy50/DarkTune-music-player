import '../../../../models/song_model.dart';
import '../../domain/models/audio_quality.dart';
import '../../domain/repositories/player_repository.dart';
import '../datasources/player_remote_datasource.dart';

class PlayerRepositoryImpl implements PlayerRepository {
  final PlayerRemoteDataSource remoteDataSource;
  AudioQuality _quality = AudioQuality.flac;

  PlayerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SongModel>> getQueue() async {
    return await remoteDataSource.fetchQueue();
  }

  @override
  Future<void> saveLikedStatus(String songId, bool isLiked) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<void> saveDownloadedStatus(String songId, bool isDownloaded) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<AudioQuality> getAudioQuality() async {
    return _quality;
  }

  @override
  Future<void> setAudioQuality(AudioQuality quality) async {
    _quality = quality;
  }
}
