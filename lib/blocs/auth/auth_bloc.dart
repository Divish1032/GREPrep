import 'package:bloc/bloc.dart';
import 'package:gre_prep/services/auth_service.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;

<<<<<<< Updated upstream
  AuthBloc({required AuthService authService}) : _authService = authService, super(AuthInitial()) {
    on<AuthEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
=======
  AuthBloc({required AuthService authService})
    : _authService = authService,
      super(AuthInitial()) {
    // Initial state can be AuthInitial or Unauthenticated
    on<AuthInitializeRequested>(_onInitializeRequested);
    on<AuthSignInWithEmailPasswordRequested>(
      _onSignInWithEmailPasswordRequested,
    );
    on<AuthSignUpWithEmailPasswordRequested>(
      _onSignUpWithEmailPasswordRequested,
    );
    on<AuthSignInWithGoogleRequested>(_onSignInWithGoogleRequested);
    on<AuthSignInWithAppleRequested>(_onSignInWithAppleRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthDeleteAccountRequested>(_onAuthDeleteAccountRequested);
    on<_AuthUserChanged>(
      _onAuthUserChanged,
    ); // Internal event for auth state changes

    // Listen to auth state changes from the service
    _authService.authStateChanges.listen((user) {
      add(_AuthUserChanged(user));
    });
  }

  void _onInitializeRequested(
    AuthInitializeRequested event,
    Emitter<AuthState> emit,
  ) async {
    _user = _authService.currentUser;
    if (_user != null) {
      final isProfileComplete = await _authService.isProfileComplete(
        _user!.uid,
      );
      if (isProfileComplete) {
        emit(Authenticated(user: _user!));
      } else {
        emit(Authenticated(user: _user!, profileIncomplete: true));
      }
    } else {
      emit(Unauthenticated());
    }
  }

  void _onAuthUserChanged(
    _AuthUserChanged event,
    Emitter<AuthState> emit,
  ) async {
    _user = event.user;
    if (_user != null) {
      final isProfileComplete = await _authService.isProfileComplete(
        _user!.uid,
      );
      if (isProfileComplete) {
        emit(Authenticated(user: _user!));
      } else {
        emit(Authenticated(user: _user!, profileIncomplete: true));
      }
    } else {
      emit(Unauthenticated());
    }
  }

  void _onSignInWithEmailPasswordRequested(
    AuthSignInWithEmailPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authService.signInWithEmailPassword(event.email, event.password);
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "An unknown error occurred"));
    } catch (e) {
      emit(AuthFailure(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  void _onSignUpWithEmailPasswordRequested(
    AuthSignUpWithEmailPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authService.registerWithEmailPassword(event.email, event.password);
      // The _onAuthUserChanged listener will handle emitting Authenticated
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? "An unknown error occurred"));
    } catch (e) {
      emit(AuthFailure(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onSignInWithGoogleRequested(
    AuthSignInWithGoogleRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());
      final userCredential = await _authService.signInWithGoogle();
      final isProfileComplete = await _authService.isProfileComplete(
        userCredential.user!.uid,
      );
      emit(
        Authenticated(
          user: userCredential.user!,
          profileIncomplete: !isProfileComplete,
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? 'Failed to sign in with Google'));
    } catch (e) {
      emit(AuthFailure(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onSignInWithAppleRequested(
    AuthSignInWithAppleRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());
      final userCredential = await _authService.signInWithApple();
      final isProfileComplete = await _authService.isProfileComplete(
        userCredential.user!.uid,
      );
      emit(
        Authenticated(
          user: userCredential.user!,
          profileIncomplete: !isProfileComplete,
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(message: e.message ?? 'Failed to sign in with Apple'));
    } catch (e) {
      emit(AuthFailure(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  void _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _authService.signOut();
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthFailure(message: "Failed to sign out"));
    }
  }

  void _onAuthDeleteAccountRequested(
    AuthDeleteAccountRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(AuthLoading());
      await _authService.deleteAccount();
      await _authService.signOut();
      emit(Unauthenticated());
      Get.offAllNamed(Routes.login);
    } catch (e) {
      emit(AuthFailure(message: "Failed to delete account"));
    }
  }
>>>>>>> Stashed changes
}
