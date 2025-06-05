part of 'app_bloc.dart';

abstract class AppEvent {
  const AppEvent();
}

class InitializeAppRequested extends AppEvent {}

class DeckFetchRequested extends AppEvent {}

class ListenDocumentUpdates extends AppEvent {}

class UpdateAppState extends AppEvent {
  final Map<String, AppWordActivity>? appWordActivity;
  final AppUser? appUser;
  final LastSession? lastSession;

  const UpdateAppState({this.appWordActivity, this.appUser, this.lastSession});
}
