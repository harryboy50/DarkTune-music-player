import '../../../../models/song_model.dart';
import '../../../home/domain/models/artist_model.dart';
import '../../domain/models/folder_model.dart';
import '../../domain/repositories/library_repository.dart';
import '../datasources/library_remote_datasource.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  final LibraryRemoteDataSource remoteDataSource;

  LibraryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SongModel>> getLikedSongs() async {
    return await remoteDataSource.fetchLikedSongs();
  }

  @override
  Future<List<SongModel>> getDownloadedSongs() async {
    return await remoteDataSource.fetchDownloadedSongs();
  }

  @override
  Future<List<SongModel>> getListeningHistory() async {
    return await remoteDataSource.fetchListeningHistory();
  }

  @override
  Future<List<ArtistModel>> getFollowedArtists() async {
    return await remoteDataSource.fetchFollowedArtists();
  }

  @override
  Future<List<FolderModel>> getFolders() async {
    return await remoteDataSource.fetchFolders();
  }

  @override
  Future<void> createFolder(String title) async {
    await Future.delayed(const Duration(milliseconds: 150));
  }
}
