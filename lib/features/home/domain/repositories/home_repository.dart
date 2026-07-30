import '../../../../models/song_model.dart';
import '../models/artist_model.dart';
import '../models/genre_model.dart';

abstract class HomeRepository {
  Future<List<SongModel>> getRecentlyPlayed();
  Future<List<SongModel>> getTrendingNow();
  Future<List<SongModel>> getMadeForYou();
  Future<List<ArtistModel>> getPopularArtists();
  Future<List<GenreModel>> getGenres();
}
