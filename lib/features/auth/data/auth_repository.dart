import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_providers.dart';

/// Result of a sign-up call. Supabase may require email confirmation before
/// a session exists.
enum SignUpResult { signedIn, needsEmailConfirmation }

/// Thin wrapper around Supabase auth so screens don't talk to the SDK
/// directly and so it can be faked in tests.
class AuthRepository {
  AuthRepository(this._client);

  final SupabaseClient? _client;

  bool get isConfigured => _client != null;

  bool get isSignedIn => _client?.auth.currentSession != null;

  Stream<AuthState> authStateChanges() =>
      _client?.auth.onAuthStateChange ?? const Stream.empty();

  Future<void> signIn({required String email, required String password}) async {
    await _requireClient().auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<SignUpResult> signUp({
    required String email,
    required String password,
  }) async {
    final response = await _requireClient().auth.signUp(
      email: email,
      password: password,
    );
    return response.session == null
        ? SignUpResult.needsEmailConfirmation
        : SignUpResult.signedIn;
  }

  Future<void> signOut() async => _client?.auth.signOut();

  SupabaseClient _requireClient() {
    final client = _client;
    if (client == null) {
      throw StateError('Supabase is not configured. See README.');
    }
    return client;
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(supabaseClientProvider)),
);
