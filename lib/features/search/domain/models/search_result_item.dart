enum SearchResultType { song, artist, album, playlist }

class SearchResultItem {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String? audioUrl;
  final SearchResultType type;

  const SearchResultItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.audioUrl,
    required this.type,
  });

  SearchResultItem copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? imageUrl,
    String? audioUrl,
    SearchResultType? type,
  }) {
    return SearchResultItem(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      imageUrl: imageUrl ?? this.imageUrl,
      audioUrl: audioUrl ?? this.audioUrl,
      type: type ?? this.type,
    );
  }

  factory SearchResultItem.fromJson(Map<String, dynamic> json) {
    return SearchResultItem(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String? ?? '',
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      audioUrl: json['audio_url'] as String?,
      type: SearchResultType.values.firstWhere(
        (t) => t.name == (json['type'] as String?),
        orElse: () => SearchResultType.song,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'image_url': imageUrl,
      'audio_url': audioUrl,
      'type': type.name,
    };
  }
}
