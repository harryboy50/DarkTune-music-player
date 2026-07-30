import '../../models/song_model.dart';

abstract class SongRepository {
  Future<List<SongModel>> getTrendingSongs();
  Future<List<SongModel>> getRecentlyPlayed();
  Future<SongModel?> getSongById(String songId);
  Future<void> toggleLike(String songId);
}
