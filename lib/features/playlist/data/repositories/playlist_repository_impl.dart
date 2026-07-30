import '../../domain/models/playlist_model.dart';
import '../../domain/repositories/playlist_repository.dart';
import '../datasources/playlist_remote_datasource.dart';

class PlaylistRepositoryImpl implements PlaylistRepository {
  final PlaylistRemoteDataSource remoteDataSource;

  PlaylistRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PlaylistModel> getPlaylistDetails(String playlistId) async {
    return await remoteDataSource.fetchPlaylistDetails(playlistId);
  }

  @override
  Future<void> updatePlaylist(PlaylistModel playlist) async {
    await remoteDataSource.savePlaylist(playlist);
  }

  @override
  Future<void> togglePinPlaylist(String playlistId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<void> togglePrivatePlaylist(String playlistId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<void> removeSongFromPlaylist(String playlistId, String songId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
