import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env.dart';

/// Initializes Supabase if it is configured. Call once before `runApp`.
Future<void> initSupabase() async {
  if (!Env.isSupabaseConfigured) return;
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );
}

/// The Supabase client, or null when the app runs without a backend
/// (for example in tests or before `env.json` is set up).
final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  if (!Env.isSupabaseConfigured) return null;
  return Supabase.instance.client;
});
