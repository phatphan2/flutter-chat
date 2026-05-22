import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _supabase;

  AuthRepositoryImpl(this._supabase);

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;
    return await _fetchProfile(user.id, user.email!);
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return _supabase.auth.onAuthStateChange.asyncMap((event) async {
      final user = event.session?.user;
      if (user == null) return null;
      return await _fetchProfile(user.id, user.email!);
    });
  }

  @override
  Future<void> signInWithEmail(String email, String password) async {
    await _supabase.auth.signInWithPassword(email: email, password: password);
  }

  @override
  Future<void> signUpWithEmail(String email, String password, String displayName) async {
    await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'display_name': displayName},
    );
  }

  @override
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  Future<UserEntity> _fetchProfile(String id, String email) async {
    try {
      final data = await _supabase.from('profiles').select().eq('id', id).single();
      return UserEntity.fromJson(data);
    } catch (e) {
      return UserEntity(id: id, email: email); // Fallback if profile not created yet
    }
  }
}
