import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCurrentUser();
  Future<void> signInWithEmail(String email, String password);
  Future<void> signUpWithEmail(String email, String password, String displayName);
  Future<void> signOut();
  Stream<UserEntity?> get authStateChanges;
}
