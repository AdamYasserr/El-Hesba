/// Build-time configuration, injected with `--dart-define-from-file=env.json`.
///
/// Never hard-code keys here. `env.json` is git-ignored; copy
/// `env.example.json` to create it.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  /// True when both Supabase values were provided at build time.
  static bool get isSupabaseConfigured =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
