class ArtistModel {
  final String id;
  final String name;
  final String imageUrl;
  final int followersCount;

  const ArtistModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.followersCount = 0,
  });

  ArtistModel copyWith({
    String? id,
    String? name,
    String? imageUrl,
    int? followersCount,
  }) {
    return ArtistModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      followersCount: followersCount ?? this.followersCount,
    );
  }

  factory ArtistModel.fromJson(Map<String, dynamic> json) {
    return ArtistModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      followersCount: json['followers_count'] ?? json['followersCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_url': imageUrl,
      'followers_count': followersCount,
    };
  }
}
