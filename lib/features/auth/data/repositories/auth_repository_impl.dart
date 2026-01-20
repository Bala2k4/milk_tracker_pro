import 'package:milk_tracker_pro/core/exceptions/auth_exceptions.dart';
import 'package:milk_tracker_pro/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:milk_tracker_pro/features/auth/data/models/user_model.dart';
import 'package:milk_tracker_pro/features/auth/domain/entities/user_entity.dart';
import 'package:milk_tracker_pro/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  
  AuthRepositoryImpl({required this.remoteDataSource});
  
  @override
  Stream<User?> get authStateChanges => remoteDataSource.authStateChanges;
  
  @override
  UserEntity? get currentUser {
    final user = remoteDataSource.currentUser;
    if (user == null) return null;
    
    return UserEntity(
      id: user.uid,
      email: user.email ?? '',
      name: user.displayName,
      photoUrl: user.photoURL,
    );
  }
  
  @override
  Future<UserEntity> signUpWithEmailAndPassword(
    String email, 
    String password,
  ) async {
    try {
      final userModel = await remoteDataSource.signUpWithEmailAndPassword(
        email, 
        password,
      );
      
      return UserEntity(
        id: userModel.id,
        email: userModel.email,
        name: userModel.name,
        photoUrl: userModel.photoUrl,
      );
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<UserEntity> signInWithEmailAndPassword(
    String email, 
    String password,
  ) async {
    try {
      final userModel = await remoteDataSource.signInWithEmailAndPassword(
        email, 
        password,
      );
      
      return UserEntity(
        id: userModel.id,
        email: userModel.email,
        name: userModel.name,
        photoUrl: userModel.photoUrl,
      );
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<UserEntity> signInWithGoogle() async {
    try {
      final userModel = await remoteDataSource.signInWithGoogle();
      
      return UserEntity(
        id: userModel.id,
        email: userModel.email,
        name: userModel.name,
        photoUrl: userModel.photoUrl,
      );
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<void> signOut() async {
    try {
      await remoteDataSource.signOut();
    } catch (e) {
      rethrow;
    }
  }
}