import '../../../../models/song_model.dart';

class PlaylistModel {
  final String id;
  final String title;
  final String description;
  final String coverUrl;
  final bool isPrivate;
  final bool isPinned;
  final bool isCollaborative;
  final List<SongModel> songs;
  final DateTime createdAt;

  const PlaylistModel({
    required this.id,
    required this.title,
    required this.description,
    required this.coverUrl,
    this.isPrivate = false,
    this.isPinned = false,
    this.isCollaborative = false,
    this.songs = const [],
    required this.createdAt,
  });

  PlaylistModel copyWith({
    String? id,
    String? title,
    String? description,
    String? coverUrl,
    bool? isPrivate,
    bool? isPinned,
    bool? isCollaborative,
    List<SongModel>? songs,
    DateTime? createdAt,
  }) {
    return PlaylistModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      isPrivate: isPrivate ?? this.isPrivate,
      isPinned: isPinned ?? this.isPinned,
      isCollaborative: isCollaborative ?? this.isCollaborative,
      songs: songs ?? this.songs,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory PlaylistModel.fromJson(Map<String, dynamic> json) {
    return PlaylistModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      coverUrl: json['cover_url'] ?? json['coverUrl'] ?? '',
      isPrivate: json['is_private'] ?? json['isPrivate'] ?? false,
      isPinned: json['is_pinned'] ?? json['isPinned'] ?? false,
      isCollaborative: json['is_collaborative'] ?? json['isCollaborative'] ?? false,
      songs: (json['songs'] as List<dynamic>?)
              ?.map((s) => SongModel.fromJson(s as Map<String, dynamic>))
              .toList() ??
          const [],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'cover_url': coverUrl,
      'is_private': isPrivate,
      'is_pinned': isPinned,
      'is_collaborative': isCollaborative,
      'songs': songs.map((s) => s.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}
