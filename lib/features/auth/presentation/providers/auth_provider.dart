import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:milk_tracker_pro/core/exceptions/auth_exceptions.dart';
import 'package:milk_tracker_pro/features/auth/domain/entities/user_entity.dart';
import 'package:milk_tracker_pro/features/auth/domain/repositories/auth_repository.dart';
import 'package:milk_tracker_pro/features/auth/presentation/forms/email.dart';
import 'package:milk_tracker_pro/features/auth/presentation/forms/password.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  throw UnimplementedError('AuthRepository should be overridden');
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});

class AuthState {
  final FormzSubmissionStatus status;
  final Email email;
  final Password password;
  final bool isValid;
  final String? errorMessage;
  final UserEntity? user;
  
  const AuthState({
    this.status = FormzSubmissionStatus.initial,
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.isValid = false,
    this.errorMessage,
    this.user,
  });
  
  AuthState copyWith({
    FormzSubmissionStatus? status,
    Email? email,
    Password? password,
    bool? isValid,
    String? errorMessage,
    UserEntity? user,
  }) {
    return AuthState(
      status: status ?? this.status,
      email: email ?? this.email,
      password: password ?? this.password,
      isValid: isValid ?? this.isValid,
      errorMessage: errorMessage ?? this.errorMessage,
      user: user ?? this.user,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  
  AuthNotifier(this._authRepository) : super(const AuthState());
  
  void emailChanged(String value) {
    final email = Email.dirty(value);
    state = state.copyWith(
      email: email,
      isValid: Formz.validate([email, state.password]),
      errorMessage: null,
    );
  }
  
  void passwordChanged(String value) {
    final password = Password.dirty(value);
    state = state.copyWith(
      password: password,
      isValid: Formz.validate([state.email, password]),
      errorMessage: null,
    );
  }
  
  Future<void> signUpWithEmailAndPassword() async {
    if (!state.isValid) return;
    
    state = state.copyWith(status: FormzSubmissionStatus.inProgress);
    
    try {
      final user = await _authRepository.signUpWithEmailAndPassword(
        state.email.value,
        state.password.value,
      );
      
      state = state.copyWith(
        status: FormzSubmissionStatus.success,
        user: user,
        errorMessage: null,
      );
    } on AuthException catch (e) {
      state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: 'An unexpected error occurred',
      );
    }
  }
  
  Future<void> signInWithEmailAndPassword() async {
    if (!state.isValid) return;
    
    state = state.copyWith(status: FormzSubmissionStatus.inProgress);
    
    try {
      final user = await _authRepository.signInWithEmailAndPassword(
        state.email.value,
        state.password.value,
      );
      
      state = state.copyWith(
        status: FormzSubmissionStatus.success,
        user: user,
        errorMessage: null,
      );
    } on AuthException catch (e) {
      state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: 'An unexpected error occurred',
      );
    }
  }
  
  Future<void> signInWithGoogle() async {
    state = state.copyWith(status: FormzSubmissionStatus.inProgress);
    
    try {
      final user = await _authRepository.signInWithGoogle();
      
      state = state.copyWith(
        status: FormzSubmissionStatus.success,
        user: user,
        errorMessage: null,
      );
    } on AuthException catch (e) {
      state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: 'An unexpected error occurred',
      );
    }
  }
  
  Future<void> signOut() async {
    try {
      await _authRepository.signOut();
      state = const AuthState();
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to sign out',
      );
    }
  }
}