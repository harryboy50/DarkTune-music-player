import '../../../../models/song_model.dart';
import '../../../home/domain/models/artist_model.dart';
import '../models/folder_model.dart';

abstract class LibraryRepository {
  Future<List<SongModel>> getLikedSongs();
  Future<List<SongModel>> getDownloadedSongs();
  Future<List<SongModel>> getListeningHistory();
  Future<List<ArtistModel>> getFollowedArtists();
  Future<List<FolderModel>> getFolders();
  Future<void> createFolder(String title);
}
