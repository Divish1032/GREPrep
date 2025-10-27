part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthInitializeRequested extends AuthEvent {} // If you have an initial check

class AuthSignInWithEmailPasswordRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInWithEmailPasswordRequested({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class AuthSignUpWithEmailPasswordRequested extends AuthEvent {
  final String email;
  final String password;
  // You might want to add other fields like name, etc.

  const AuthSignUpWithEmailPasswordRequested({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class AuthSignInWithGoogleRequested extends AuthEvent {}

class AuthSignInWithAppleRequested extends AuthEvent {}

class AuthSignOutRequested extends AuthEvent {}

class AuthDeleteAccountRequested extends AuthEvent {}

// Internal event to notify BLoC about auth state changes from the service
class _AuthUserChanged extends AuthEvent {
  final User? user;
  const _AuthUserChanged(this.user);

  @override
  List<Object?> get props => [user];
}
