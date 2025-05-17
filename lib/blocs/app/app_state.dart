part of 'app_bloc.dart';

enum AppStateStatus { init, loading, success, error }

class AppState extends Equatable {
  final AppUser appUser;
  final AppStateStatus status;
  final List<Deck> decks;
  final LastSession? lastSession;
  final String? errorMessage;
  final Map<String, AppWordActivity> wordActivity;

  const AppState({
    this.decks = const [],
    this.lastSession,
    this.appUser = AppUser.empty,
    this.status = AppStateStatus.init,
    this.errorMessage,
    this.wordActivity = const {},
  });

  @override
  List<Object?> get props => [appUser, decks, lastSession, wordActivity, status, errorMessage];

  AppState copyWith({
    AppUser? appUser,
    AppStateStatus? status,
    List<Deck>? decks,
    LastSession? lastSession,
    Map<String, AppWordActivity>? wordActivity,
    String? errorMessage,
  }) {
    return AppState(
      appUser: appUser ?? this.appUser,
      status: status ?? this.status,
      decks: decks ?? this.decks,
      lastSession: lastSession ?? this.lastSession,
      wordActivity: wordActivity ?? this.wordActivity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
