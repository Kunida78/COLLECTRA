// Authentication: Supabase email/password sign-in + registration.
// Exposes an auth-state stream so the shell can gate screens.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../main.dart' show supabaseEnabled;

SupabaseClient? get _clientOrNull =>
    supabaseEnabled ? Supabase.instance.client : null;

/// null = signed out; User = signed in. Emits null when offline mode.
final authStateProvider = StreamProvider<User?>((ref) {
  final client = _clientOrNull;
  if (client == null) return Stream.value(null);
  return client.auth.onAuthStateChange
      .map((event) => event.session?.user)
      .cast<User?>();
});

class AuthRepository {
  SupabaseClient get _client {
    final c = _clientOrNull;
    if (c == null) {
      throw StateError('Supabase is not configured — offline mode.');
    }
    return c;
  }

  bool get available => _clientOrNull != null;
  User? get currentUser => _clientOrNull?.auth.currentUser;

  Future<void> signIn(String email, String password) =>
      _client.auth.signInWithPassword(email: email, password: password);

  Future<void> register(String email, String password) =>
      _client.auth.signUp(email: email, password: password);

  Future<void> signOut() => _client.auth.signOut();
}

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository());
