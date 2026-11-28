import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Konfigirasyon app la.
///
/// Li kle Supabase nan lòd sa a:
/// 1. `--dart-define` (rekomande pou pwodiksyon / web)
///    ex: flutter run -d chrome --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
/// 2. Fichye `.env` nan rasin pwojè a (flutter_dotenv)
class AppConfig {
  static const String defaultSupabaseUrl = 'https://oykuhhogcdbmoybskexd.supabase.co';
  static const String defaultSupabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im95a3VoaG9nY2RibW95YnNrZXhkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA5MTk1OTksImV4cCI6MjA5NjQ5NTU5OX0.xbIdgA6-DCILYkDQcl_VzWgz7HmIlHYhmRp0u_a87F4';

  static String get supabaseUrl => _pick(
        const String.fromEnvironment('SUPABASE_URL'),
        _env('SUPABASE_URL'),
        defaultSupabaseUrl,
      );

  static String get supabaseAnonKey => _pick(
        const String.fromEnvironment('SUPABASE_ANON_KEY'),
        _env('SUPABASE_ANON_KEY'),
        defaultSupabaseAnonKey,
      );

  static bool get isConfigured =>
      supabaseUrl.startsWith('http') && supabaseAnonKey.isNotEmpty;

  static String _pick(String dartDefine, String? env, [String fallback = '']) {
    if (dartDefine.isNotEmpty) return dartDefine;
    if (env != null && env.isNotEmpty) return env;
    return fallback;
  }

  static String? _env(String key) {
    try {
      return dotenv.env[key];
    } catch (_) {
      return null;
    }
  }
}
