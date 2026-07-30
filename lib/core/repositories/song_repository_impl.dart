import '../../datasources/mock_music_data.dart';
import '../../models/song_model.dart';
import 'song_repository.dart';

class SongRepositoryImpl implements SongRepository {
  @override
  Future<List<SongModel>> getTrendingSongs() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return MockMusicData.sampleSongs;
  }

  @override
  Future<List<SongModel>> getRecentlyPlayed() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return MockMusicData.sampleSongs.take(3).toList();
  }

  @override
  Future<SongModel?> getSongById(String songId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return MockMusicData.sampleSongs.firstWhere((s) => s.id == songId);
  }

  @override
  Future<void> toggleLike(String songId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
