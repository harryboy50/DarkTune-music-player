class SongModel {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String albumArtUrl;
  final String audioUrl;
  final Duration duration;
  final bool isLiked;
  final bool isDownloaded;
  final String? lyrics;

  const SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.albumArtUrl,
    required this.audioUrl,
    required this.duration,
    this.isLiked = false,
    this.isDownloaded = false,
    this.lyrics,
  });

  SongModel copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? albumArtUrl,
    String? audioUrl,
    Duration? duration,
    bool? isLiked,
    bool? isDownloaded,
    String? lyrics,
  }) {
    return SongModel(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      albumArtUrl: albumArtUrl ?? this.albumArtUrl,
      audioUrl: audioUrl ?? this.audioUrl,
      duration: duration ?? this.duration,
      isLiked: isLiked ?? this.isLiked,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      lyrics: lyrics ?? this.lyrics,
    );
  }

  factory SongModel.fromJson(Map<String, dynamic> json) {
    return SongModel(
      id: json['id'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
      album: json['album'] as String,
      albumArtUrl: json['album_art_url'] ?? json['albumArtUrl'] ?? '',
      audioUrl: json['audio_url'] ?? json['audioUrl'] ?? '',
      duration: Duration(seconds: json['duration_seconds'] ?? json['durationSeconds'] ?? 180),
      isLiked: json['is_liked'] ?? json['isLiked'] ?? false,
      isDownloaded: json['is_downloaded'] ?? json['isDownloaded'] ?? false,
      lyrics: json['lyrics'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'album_art_url': albumArtUrl,
      'audio_url': audioUrl,
      'duration_seconds': duration.inSeconds,
      'is_liked': isLiked,
      'is_downloaded': isDownloaded,
      'lyrics': lyrics,
    };
  }
}
