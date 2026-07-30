import '../../features/home/domain/models/artist_model.dart';

abstract class ArtistRepository {
  Future<List<ArtistModel>> getPopularArtists();
  Future<ArtistModel?> getArtistById(String artistId);
  Future<void> toggleFollowArtist(String artistId);
}
