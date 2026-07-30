import 'song_model.dart';

class AlbumModel {
  final String id;
  final String title;
  final String artist;
  final String coverUrl;
  final int releaseYear;
  final List<SongModel> songs;

  const AlbumModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.coverUrl,
    required this.releaseYear,
    this.songs = const [],
  });

  AlbumModel copyWith({
    String? id,
    String? title,
    String? artist,
    String? coverUrl,
    int? releaseYear,
    List<SongModel>? songs,
  }) {
    return AlbumModel(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      coverUrl: coverUrl ?? this.coverUrl,
      releaseYear: releaseYear ?? this.releaseYear,
      songs: songs ?? this.songs,
    );
  }

  factory AlbumModel.fromJson(Map<String, dynamic> json) {
    return AlbumModel(
      id: json['id'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
      coverUrl: json['cover_url'] ?? json['coverUrl'] ?? '',
      releaseYear: json['release_year'] ?? json['releaseYear'] ?? 2026,
      songs: (json['songs'] as List<dynamic>?)
              ?.map((s) => SongModel.fromJson(s as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'cover_url': coverUrl,
      'release_year': releaseYear,
      'songs': songs.map((s) => s.toJson()).toList(),
    };
  }
}
