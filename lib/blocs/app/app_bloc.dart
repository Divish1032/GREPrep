import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gre_prep/constants/dummy.dart';
import 'package:gre_prep/models/app_user_model.dart';
import 'package:gre_prep/models/last_session.dart';

import '../../models/app_word_activity_model.dart';
import '../../models/deck_model.dart';
import '../../services/app_service.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final AppService _service;
  StreamSubscription<AppUser>? appUserStreamSubscription;
  StreamSubscription<Map<String, AppWordActivity>>? wordActivityStreamSubscription;

  final String userId = 'Z5ZYguQ3nqjqSApQxZaH';

  AppBloc(this._service) : super(AppState()) {
    on<InitializeAppRequested>(_onInitializeAppRequested);
    on<DeckFetchRequested>(_onDeckFetchRequested);
    on<UpdateAppState>(_onUpdateAppState);
    on<ListenDocumentUpdates>(_onListenDocumentUpdates);
  }

  void _onInitializeAppRequested(InitializeAppRequested event, Emitter<AppState> emit) async {
    emit(state.copyWith(status: AppStateStatus.loading));
    try {
      final response = await Future.wait([
        _service.fetchDecks(),
        _service.fetchLastUserSessionData(userId),
        _service.fetchAppUserDocument(userId),
        _service.fetchAppUserWordActivityDocument(userId),
      ]);
      emit(
        state.copyWith(
          status: AppStateStatus.success,
          decks: response[0] as List<Deck>,
          lastSession: response[1] as LastSession,
          appUser: response[2] as AppUser,
          wordActivity: response[3] as Map<String, AppWordActivity>,
        ),
      );
      add(ListenDocumentUpdates());
    } catch (e) {
      emit(state.copyWith(status: AppStateStatus.error, errorMessage: e.toString()));
    }
  }

  void _onListenDocumentUpdates(ListenDocumentUpdates event, Emitter<AppState> emit) async {
    appUserStreamSubscription?.cancel();
    wordActivityStreamSubscription?.cancel();

    appUserStreamSubscription = _service.streamAppUserDocument(userId).listen((appUser) {
      add(UpdateAppState(appUser: appUser));
    });

    wordActivityStreamSubscription = _service.streamAppUserWordActivityDocument(userId).listen((activity) {
      add(UpdateAppState(appWordActivity: activity));
    });
  }

  void _onUpdateAppState(UpdateAppState event, Emitter<AppState> emit) async {
    emit(state.copyWith(wordActivity: event.appWordActivity, appUser: event.appUser));
  }

  void _onDeckFetchRequested(DeckFetchRequested event, Emitter<AppState> emit) async {
    {
      emit(state.copyWith(status: AppStateStatus.loading));
      try {
        final decks = await _service.fetchDecks();
        final lastSession = lastDummySession;
        emit(state.copyWith(status: AppStateStatus.success, decks: decks, lastSession: lastSession));
      } catch (e) {
        emit(state.copyWith(status: AppStateStatus.error, errorMessage: e.toString()));
      }
    }
  }
}
