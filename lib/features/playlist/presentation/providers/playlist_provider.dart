import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../models/song_model.dart';
import '../../domain/models/playlist_model.dart';
import '../../domain/models/playlist_sort_option.dart';
import '../../domain/repositories/playlist_repository.dart';
import '../../data/datasources/playlist_remote_datasource.dart';
import '../../data/repositories/playlist_repository_impl.dart';

class PlaylistState {
  final PlaylistModel? playlist;
  final PlaylistSortOption sortOption;
  final String searchQuery;
  final bool isLoading;

  const PlaylistState({
    this.playlist,
    this.sortOption = PlaylistSortOption.dateAdded,
    this.searchQuery = '',
    this.isLoading = false,
  });

  PlaylistState copyWith({
    PlaylistModel? playlist,
    PlaylistSortOption? sortOption,
    String? searchQuery,
    bool? isLoading,
  }) {
    return PlaylistState(
      playlist: playlist ?? this.playlist,
      sortOption: sortOption ?? this.sortOption,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  List<SongModel> get filteredAndSortedSongs {
    if (playlist == null) return [];
    var list = playlist!.songs.where((song) {
      final q = searchQuery.toLowerCase();
      return song.title.toLowerCase().contains(q) || song.artist.toLowerCase().contains(q);
    }).toList();

    switch (sortOption) {
      case PlaylistSortOption.title:
        list.sort((a, b) => a.title.compareTo(b.title));
        break;
      case PlaylistSortOption.artist:
        list.sort((a, b) => a.artist.compareTo(b.artist));
        break;
      case PlaylistSortOption.dateAdded:
      case PlaylistSortOption.custom:
        break;
    }
    return list;
  }
}

class PlaylistNotifier extends StateNotifier<PlaylistState> {
  final PlaylistRepository _repository;

  PlaylistNotifier(this._repository) : super(const PlaylistState()) {
    loadPlaylist('p1');
  }

  Future<void> loadPlaylist(String playlistId) async {
    state = state.copyWith(isLoading: true);
    final data = await _repository.getPlaylistDetails(playlistId);
    state = state.copyWith(playlist: data, isLoading: false);
  }

  void setSortOption(PlaylistSortOption option) {
    state = state.copyWith(sortOption: option);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void togglePin() {
    if (state.playlist == null) return;
    final updated = state.playlist!.copyWith(isPinned: !state.playlist!.isPinned);
    state = state.copyWith(playlist: updated);
    _repository.togglePinPlaylist(updated.id);
  }

  void togglePrivate() {
    if (state.playlist == null) return;
    final updated = state.playlist!.copyWith(isPrivate: !state.playlist!.isPrivate);
    state = state.copyWith(playlist: updated);
    _repository.togglePrivatePlaylist(updated.id);
  }

  void updateMetadata(String title, String description) {
    if (state.playlist == null) return;
    final updated = state.playlist!.copyWith(title: title, description: description);
    state = state.copyWith(playlist: updated);
    _repository.updatePlaylist(updated);
  }

  void removeSong(String songId) {
    if (state.playlist == null) return;
    final updatedSongs = state.playlist!.songs.where((s) => s.id != songId).toList();
    final updated = state.playlist!.copyWith(songs: updatedSongs);
    state = state.copyWith(playlist: updated);
    _repository.removeSongFromPlaylist(songId, updated.id);
  }
}

final playlistRepositoryProvider = Provider<PlaylistRepository>((ref) {
  return PlaylistRepositoryImpl(remoteDataSource: FakePlaylistRemoteDataSource());
});

final playlistProvider = StateNotifierProvider<PlaylistNotifier, PlaylistState>((ref) {
  final repo = ref.watch(playlistRepositoryProvider);
  return PlaylistNotifier(repo);
});
