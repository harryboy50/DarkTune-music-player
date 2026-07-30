import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../models/song_model.dart';
import '../../../../core/storage/favorites_storage.dart';
import '../../../../core/storage/downloads_storage.dart';
import '../../../home/domain/models/artist_model.dart';
import '../../domain/models/folder_model.dart';
import '../../domain/models/library_filter.dart';
import '../../domain/repositories/library_repository.dart';
import '../../data/datasources/library_remote_datasource.dart';
import '../../data/repositories/library_repository_impl.dart';

class LibraryState {
  final LibraryFilter activeFilter;
  final bool isOfflineOnly;
  final List<SongModel> likedSongs;
  final List<SongModel> downloadedSongs;
  final List<SongModel> history;
  final List<ArtistModel> followedArtists;
  final List<FolderModel> folders;
  final bool isLoading;

  const LibraryState({
    this.activeFilter = LibraryFilter.all,
    this.isOfflineOnly = false,
    this.likedSongs = const [],
    this.downloadedSongs = const [],
    this.history = const [],
    this.followedArtists = const [],
    this.folders = const [],
    this.isLoading = false,
  });

  LibraryState copyWith({
    LibraryFilter? activeFilter,
    bool? isOfflineOnly,
    List<SongModel>? likedSongs,
    List<SongModel>? downloadedSongs,
    List<SongModel>? history,
    List<ArtistModel>? followedArtists,
    List<FolderModel>? folders,
    bool? isLoading,
  }) {
    return LibraryState(
      activeFilter: activeFilter ?? this.activeFilter,
      isOfflineOnly: isOfflineOnly ?? this.isOfflineOnly,
      likedSongs: likedSongs ?? this.likedSongs,
      downloadedSongs: downloadedSongs ?? this.downloadedSongs,
      history: history ?? this.history,
      followedArtists: followedArtists ?? this.followedArtists,
      folders: folders ?? this.folders,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class LibraryNotifier extends StateNotifier<LibraryState> {
  final LibraryRepository _repository;

  LibraryNotifier(this._repository) : super(const LibraryState()) {
    loadLibraryData();
  }

  Future<void> loadLibraryData() async {
    state = state.copyWith(isLoading: true);
    final storedFavs = FavoritesStorage.getFavorites();
    final storedDownloads = DownloadsStorage.getDownloads();
    final repoLiked = await _repository.getLikedSongs();
    final repoDownloaded = await _repository.getDownloadedSongs();

    final liked = storedFavs.isNotEmpty ? storedFavs : repoLiked;
    final downloaded = storedDownloads.isNotEmpty ? storedDownloads : repoDownloaded;
    final history = await _repository.getListeningHistory();
    final artists = await _repository.getFollowedArtists();
    final folders = await _repository.getFolders();

    state = state.copyWith(
      likedSongs: liked,
      downloadedSongs: downloaded,
      history: history,
      followedArtists: artists,
      folders: folders,
      isLoading: false,
    );
  }

  void setFilter(LibraryFilter filter) {
    state = state.copyWith(activeFilter: filter);
  }

  void toggleOfflineOnly() {
    state = state.copyWith(isOfflineOnly: !state.isOfflineOnly);
  }

  Future<void> createFolder(String title) async {
    await _repository.createFolder(title);
    final updatedFolders = List<FolderModel>.from(state.folders)
      ..add(FolderModel(id: DateTime.now().toString(), title: title, trackCount: 0));
    state = state.copyWith(folders: updatedFolders);
  }
}

final libraryRepositoryProvider = Provider<LibraryRepository>((ref) {
  return LibraryRepositoryImpl(remoteDataSource: FakeLibraryRemoteDataSource());
});

final libraryProvider = StateNotifierProvider<LibraryNotifier, LibraryState>((ref) {
  final repo = ref.watch(libraryRepositoryProvider);
  return LibraryNotifier(repo);
});
