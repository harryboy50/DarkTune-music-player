abstract class EnvConfig {
  static const String appName = 'DarkTune';
  static const String appTagline = 'Feel Every Beat.';
  static const String appVersion = '1.0.0';

  // Base REST API Endpoint
  static const String apiBaseUrl = 'https://api.darktune.app/v1';

  // Supabase Auth Configuration Placeholders
  static const String supabaseUrl = 'https://your-supabase-project.supabase.co';
  static const String supabaseAnonKey = 'your-supabase-anon-key';

  // Network Timeouts
  static const int connectTimeout = 15000; // 15 seconds
  static const int receiveTimeout = 15000;
  static const int sendTimeout = 15000;
}
