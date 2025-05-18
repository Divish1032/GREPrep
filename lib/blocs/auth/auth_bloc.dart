import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import User
import 'package:gre_prep/services/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;
  User? _user; // Keep track of the user

  AuthBloc({required AuthService authService})
      : _authService = authService,
        super(AuthInitial()) { // Initial state can be AuthInitial or Unauthenticated
    on<AuthInitializeRequested>(_onInitializeRequested);
    on<AuthSignInWithEmailPasswordRequested>(_onSignInWithEmailPasswordRequested);
    on<AuthSignUpWithEmailPasswordRequested>(_onSignUpWithEmailPasswordRequested);
    on<AuthSignInWithGoogleRequested>(_onSignInWithGoogleRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<_AuthUserChanged>(_onAuthUserChanged); // Internal event for auth state changes

    // Listen to auth state changes from the service
    _authService.authStateChanges.listen((user) {
      add(_AuthUserChanged(user));
    });
  }

  void _onInitializeRequested(
      AuthInitializeRequested event, Emitter<AuthState> emit) async {
    // You might already have logic here, adjust as needed
    _user = _authService.currentUser;
    if (_user != null) {
      emit(Authenticated(user: _user!));
    } else {
      emit(Unauthenticated());
    }
  }

  void _onAuthUserChanged(_AuthUserChanged event, Emitter<AuthState> emit) {
    _user = event.user;
    if (_user != null) {
      emit(Authenticated(user: _user!));
    } else {
      emit(Unauthenticated());
    }
  }

  void _onSignInWithEmailPasswordRequested(
      AuthSignInWithEmailPasswordRequested event,
      Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final userCredential = await _authService.signInWithEmailAndPassword(
          event.email, event.password);
      if (userCredential?.user != null) {
        // The _onAuthUserChanged listener will handle emitting Authenticated
      } else {
        emit(AuthFailure(message: "Sign in failed. Please try again.")); // Or specific error
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "An unknown error occurred."));
    } catch (e) {
      emit(AuthFailure(message: "An unexpected error occurred."));
    }
  }

  void _onSignUpWithEmailPasswordRequested(
      AuthSignUpWithEmailPasswordRequested event,
      Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final userCredential = await _authService.createUserWithEmailAndPassword(
          event.email, event.password);
      if (userCredential?.user != null) {
        // The _onAuthUserChanged listener will handle emitting Authenticated
      } else {
        emit(AuthFailure(message: "Sign up failed. Please try again."));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "An unknown error occurred."));
    } catch (e) {
      emit(AuthFailure(message: "An unexpected error occurred."));
    }
  }

  void _onSignInWithGoogleRequested(
      AuthSignInWithGoogleRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final userCredential = await _authService.signInWithGoogle();
      if (userCredential?.user != null) {
        // The _onAuthUserChanged listener will handle emitting Authenticated
      } else {
        // User might have cancelled Google Sign In
        emit(Unauthenticated()); // Or a specific state like AuthCancelled
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "An unknown error occurred."));
    } catch (e) {
      emit(AuthFailure(message: "An unexpected error occurred."));
    }
  }

  void _onSignOutRequested(
      AuthSignOutRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await _authService.signOut();
      // The _onAuthUserChanged listener will handle emitting Unauthenticated
    } catch (e) {
      emit(AuthFailure(message: "Sign out failed. Please try again."));
    }
  }
}
