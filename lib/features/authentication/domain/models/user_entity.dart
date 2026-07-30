class UserEntity {
  final String id;
  final String email;
  final String displayName;
  final String? avatarUrl;
  final bool isPremium;

  const UserEntity({
    required this.id,
    required this.email,
    required this.displayName,
    this.avatarUrl,
    this.isPremium = false,
  });

  factory UserEntity.guest() {
    return const UserEntity(
      id: 'guest_123',
      email: 'guest@darktune.app',
      displayName: 'Guest User',
      isPremium: false,
    );
  }

  UserEntity copyWith({
    String? id,
    String? email,
    String? displayName,
    String? avatarUrl,
    bool? isPremium,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isPremium: isPremium ?? this.isPremium,
    );
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['display_name'] ?? json['displayName'] ?? '',
      avatarUrl: json['avatar_url'] as String?,
      isPremium: json['is_premium'] ?? json['isPremium'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'display_name': displayName,
      'avatar_url': avatarUrl,
      'is_premium': isPremium,
    };
  }
}
