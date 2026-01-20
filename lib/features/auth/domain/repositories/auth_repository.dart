import 'package:firebase_auth/firebase_auth.dart';
import 'package:milk_tracker_pro/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Stream<User?> get authStateChanges;
  UserEntity? get currentUser;
  
  Future<UserEntity> signUpWithEmailAndPassword(
    String email, 
    String password,
  );
  Future<UserEntity> signInWithEmailAndPassword(
    String email, 
    String password,
  );
  Future<UserEntity> signInWithGoogle();
  Future<void> signOut();
}