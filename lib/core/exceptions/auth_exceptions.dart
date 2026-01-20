class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  
  @override
  String toString() => 'AuthException: $message';
}

class EmailAlreadyInUseException extends AuthException {
  EmailAlreadyInUseException() : super('Email is already in use');
}

class InvalidCredentialsException extends AuthException {
  InvalidCredentialsException() : super('Invalid email or password');
}

class WeakPasswordException extends AuthException {
  WeakPasswordException() : super('Password is too weak');
}

class UserNotFoundException extends AuthException {
  UserNotFoundException() : super('User not found');
}

class GoogleSignInException extends AuthException {
  GoogleSignInException() : super('Google sign in failed');
}