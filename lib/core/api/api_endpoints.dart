abstract class ApiEndpoints {
  // User Endpoints
  static const String userProfile = '/user/profile';
  static const String updateProfile = '/user/update';
  static const String userStats = '/user/stats';

  // Song Endpoints
  static const String trendingSongs = '/songs/trending';
  static const String recentlyPlayed = '/songs/recently-played';
  static const String songStreamUrl = '/songs/{id}/stream';
  static const String songLyrics = '/songs/{id}/lyrics';
  static const String likeSong = '/songs/{id}/like';

  // Playlist Endpoints
  static const String playlists = '/playlists';
  static const String createPlaylist = '/playlists/create';
  static const String updatePlaylist = '/playlists/{id}';
  static const String playlistTracks = '/playlists/{id}/tracks';
  static const String inviteLink = '/playlists/{id}/invite';

  // Notification Endpoints
  static const String notifications = '/notifications';
  static const String markNotificationRead = '/notifications/{id}/read';

  // Analytics Endpoints
  static const String logPlayEvent = '/analytics/play-event';
  static const String logQualityMetric = '/analytics/quality-metric';
}
