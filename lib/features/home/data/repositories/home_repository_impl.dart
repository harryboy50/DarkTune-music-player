import '../../../../models/song_model.dart';
import '../../domain/models/artist_model.dart';
import '../../domain/models/genre_model.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_datasource.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SongModel>> getRecentlyPlayed() async {
    return await remoteDataSource.fetchRecentlyPlayed();
  }

  @override
  Future<List<SongModel>> getTrendingNow() async {
    return await remoteDataSource.fetchTrendingNow();
  }

  @override
  Future<List<SongModel>> getMadeForYou() async {
    return await remoteDataSource.fetchMadeForYou();
  }

  @override
  Future<List<ArtistModel>> getPopularArtists() async {
    return await remoteDataSource.fetchPopularArtists();
  }

  @override
  Future<List<GenreModel>> getGenres() async {
    return await remoteDataSource.fetchGenres();
  }
}
