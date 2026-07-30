import '../../../../datasources/mock_music_data.dart';
import '../../domain/models/playlist_model.dart';

abstract class PlaylistRemoteDataSource {
  Future<PlaylistModel> fetchPlaylistDetails(String playlistId);
  Future<void> savePlaylist(PlaylistModel playlist);
}

class FakePlaylistRemoteDataSource implements PlaylistRemoteDataSource {
  @override
  Future<PlaylistModel> fetchPlaylistDetails(String playlistId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return PlaylistModel(
      id: playlistId,
      title: 'Night Drive Synth',
      description: 'The ultimate dark synthwave & nocturnal electronic beats playlist.',
      coverUrl: 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=600&q=80',
      isPrivate: false,
      isPinned: true,
      isCollaborative: true,
      songs: MockMusicData.sampleSongs,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  @override
  Future<void> savePlaylist(PlaylistModel playlist) async {
    await Future.delayed(const Duration(milliseconds: 150));
  }
}
