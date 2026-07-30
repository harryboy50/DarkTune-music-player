import '../models/playlist_model.dart';

abstract class PlaylistRepository {
  Future<PlaylistModel> getPlaylistDetails(String playlistId);
  Future<void> updatePlaylist(PlaylistModel playlist);
  Future<void> togglePinPlaylist(String playlistId);
  Future<void> togglePrivatePlaylist(String playlistId);
  Future<void> removeSongFromPlaylist(String playlistId, String songId);
}
