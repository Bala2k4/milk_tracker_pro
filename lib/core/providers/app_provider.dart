import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:milk_tracker_pro/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:milk_tracker_pro/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:milk_tracker_pro/features/auth/domain/repositories/auth_repository.dart';
import 'package:milk_tracker_pro/features/auth/presentation/providers/auth_provider.dart';
import 'package:milk_tracker_pro/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:milk_tracker_pro/features/milk_tracker/data/datasources/milk_remote_data_source.dart';
import 'package:milk_tracker_pro/features/milk_tracker/presentation/providers/milk_tracker_provider.dart';

// Firebase Providers
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final googleSignInProvider = Provider<GoogleSignIn>((ref) {
  return GoogleSignIn(
    scopes: ['email', 'profile'],
  );
});

// Data Source Providers
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(
    firebaseAuth: ref.watch(firebaseAuthProvider),
    googleSignIn: ref.watch(googleSignInProvider),
  );
});

final milkRemoteDataSourceProvider = Provider<MilkRemoteDataSource>((ref) {
  return MilkRemoteDataSourceImpl(
    firestore: ref.watch(firestoreProvider),
  );
});

// Repository Providers
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
  );
});

// State Providers
final authStateProvider = StreamProvider<User?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});

// Auth Provider Override
final authProviderOverride = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});