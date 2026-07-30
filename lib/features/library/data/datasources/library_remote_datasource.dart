import '../../../../models/song_model.dart';
import '../../../../datasources/mock_music_data.dart';
import '../../../home/domain/models/artist_model.dart';
import '../../domain/models/folder_model.dart';

abstract class LibraryRemoteDataSource {
  Future<List<SongModel>> fetchLikedSongs();
  Future<List<SongModel>> fetchDownloadedSongs();
  Future<List<SongModel>> fetchListeningHistory();
  Future<List<ArtistModel>> fetchFollowedArtists();
  Future<List<FolderModel>> fetchFolders();
}

class FakeLibraryRemoteDataSource implements LibraryRemoteDataSource {
  final List<FolderModel> _folders = [
    const FolderModel(id: 'f1', title: 'Night Drive Mixes', trackCount: 42),
    const FolderModel(id: 'f2', title: 'Focus Flow', trackCount: 28),
    const FolderModel(id: 'f3', title: 'Cyberpunk Soundtracks', trackCount: 15),
  ];

  @override
  Future<List<SongModel>> fetchLikedSongs() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockMusicData.sampleSongs.where((s) => s.isLiked).toList();
  }

  @override
  Future<List<SongModel>> fetchDownloadedSongs() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockMusicData.sampleSongs.where((s) => s.isDownloaded).toList();
  }

  @override
  Future<List<SongModel>> fetchListeningHistory() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockMusicData.sampleSongs;
  }

  @override
  Future<List<ArtistModel>> fetchFollowedArtists() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const [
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
  }

  @override
  Future<List<FolderModel>> fetchFolders() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_folders);
  }
}
