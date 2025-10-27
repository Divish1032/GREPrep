import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gre_prep/models/app_user_model.dart';

import '../../models/app_word_activity_model.dart';
import '../../models/deck_model.dart';
import '../../models/last_session.dart';
import '../../services/app_service.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final AppService _service;
  StreamSubscription<AppUser>? appUserStreamSubscription;
  StreamSubscription<(Map<String, AppWordActivity>, LastSession)>? wordActivityStreamSubscription;

  String get userId => FirebaseAuth.instance.currentUser?.uid ?? '';

  AppBloc(this._service) : super(AppState()) {
    on<InitializeAppRequested>(_onInitializeAppRequested);
    on<UpdateAppState>(_onUpdateAppState);
    on<ListenDocumentUpdates>(_onListenDocumentUpdates);
  }

  void _onInitializeAppRequested(InitializeAppRequested event, Emitter<AppState> emit) async {
    if (userId.isEmpty) {
      emit(state.copyWith(status: AppStateStatus.error, errorMessage: 'User not authenticated'));
      return;
    }

    emit(state.copyWith(status: AppStateStatus.loading));
    try {
      final response = await Future.wait([
        _service.fetchDecks(),
        _service.fetchAppUserDocument(userId),
        _service.fetchAppConstants(),
      ]);

      final (wordActivity, lastSession) = await _service.fetchAppUserWordActivityDocument(userId);

      emit(
        state.copyWith(
          status: AppStateStatus.success,
          decks: response[0] as List<Deck>,
          appUser: response[1] as AppUser,
          appConstants: response[2] as Map<String, dynamic>,
          wordActivity: wordActivity,
          lastSession: lastSession,
        ),
      );
      add(ListenDocumentUpdates());
    } catch (e) {
      emit(state.copyWith(status: AppStateStatus.error, errorMessage: e.toString()));
    }
  }

  void _onListenDocumentUpdates(ListenDocumentUpdates event, Emitter<AppState> emit) async {
    if (userId.isEmpty) return;

    appUserStreamSubscription?.cancel();
    wordActivityStreamSubscription?.cancel();

    appUserStreamSubscription = _service.streamAppUserDocument(userId).listen((appUser) {
      add(UpdateAppState(appUser: appUser));
    });

    wordActivityStreamSubscription = _service.streamAppUserWordActivityDocument(userId).listen((response) {
      final (appWordActivity, lastSession) = response;
      add(UpdateAppState(appWordActivity: appWordActivity, lastSession: lastSession));
    });
  }

  void _onUpdateAppState(UpdateAppState event, Emitter<AppState> emit) async {
    emit(
      state.copyWith(
        wordActivity: event.appWordActivity ?? state.wordActivity,
        appUser: event.appUser ?? state.appUser,
        lastSession: event.lastSession ?? state.lastSession,
      ),
    );
  }

  @override
  Future<void> close() {
    appUserStreamSubscription?.cancel();
    wordActivityStreamSubscription?.cancel();
    return super.close();
  }
}
