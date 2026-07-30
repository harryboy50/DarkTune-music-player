import '../../features/home/domain/models/artist_model.dart';
import 'artist_repository.dart';

class ArtistRepositoryImpl implements ArtistRepository {
  final List<ArtistModel> _sampleArtists = const [
    ArtistModel(
      id: 'art1',
      name: 'Kavinsky',
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
      followersCount: 1250000,
    ),
    ArtistModel(
      id: 'art2',
      name: 'Lofi Girl',
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&q=80',
      followersCount: 3400000,
    ),
  ];

  @override
  Future<List<ArtistModel>> getPopularArtists() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _sampleArtists;
  }

  @override
  Future<ArtistModel?> getArtistById(String artistId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _sampleArtists.firstWhere((a) => a.id == artistId);
  }

  @override
  Future<void> toggleFollowArtist(String artistId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
