part of 'app_bloc.dart';

enum AppStateStatus { init, loading, success, error }

class AppState extends Equatable {
  final AppUser appUser;
  final AppStateStatus status;
  final List<Deck> decks;
  final LastSession lastSession;
  final String? errorMessage;
  final Map<String, AppWordActivity> wordActivity;
  final Map<String, dynamic> appConstants;

  const AppState({
    this.decks = const [],
    this.lastSession = LastSession.empty,
    this.appUser = AppUser.empty,
    this.status = AppStateStatus.init,
    this.errorMessage,
    this.wordActivity = const {},
    this.appConstants = const {},
  });

  @override
  List<Object?> get props => [appUser, decks, lastSession, wordActivity, status, errorMessage, appConstants];

  AppState copyWith({
    AppUser? appUser,
    AppStateStatus? status,
    List<Deck>? decks,
    LastSession? lastSession,
    Map<String, AppWordActivity>? wordActivity,
    Map<String, dynamic>? appConstants,
    String? errorMessage,
  }) {
    return AppState(
      appUser: appUser ?? this.appUser,
      status: status ?? this.status,
      decks: decks ?? this.decks,
      lastSession: lastSession ?? this.lastSession,
      wordActivity: wordActivity ?? this.wordActivity,
      appConstants: appConstants ?? this.appConstants,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
