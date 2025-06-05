import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/app/app_bloc.dart';
import 'package:gre_prep/models/deck_model.dart';
import 'package:gre_prep/models/word_model.dart';

import '../../services/app_service.dart';

part 'deck_event.dart';
part 'deck_state.dart';

class DeckBloc extends Bloc<DeckEvent, DeckState> {
  final AppBloc _appBloc;
  final AppService _service;

  DeckBloc(this._appBloc, this._service) : super(DeckState(controller: CardSwiperController(), wordList: [])) {
    on<InitializeDeckRequested>(_onInitializeDeckRequested);
    on<MarkWorkAsKnownRequested>(_onMarkWorkAsKnownRequested);
    on<MarkWorkAsNotKnownRequested>(_onMarkWorkAsNotKnownRequested);
    on<LastSessionDataUpdate>(_onLastSessionDataUpdate);
    on<ReorderDeckWithSRA>(_onReorderDeckWithSRA);
    on<ResetDeck>(_onResetDeck);
  }

  void _onInitializeDeckRequested(InitializeDeckRequested event, Emitter<DeckState> emit) async {
    emit(state.copyWith(status: DeckStateStatus.loading, isMeaningLoading: true, deckId: event.deckId));

    Deck? greDeck = _appBloc.state.decks.firstWhereOrNull((a) => a.id == event.deckId);

    if (greDeck != null) {
      try {
        List<String>? deckOrderWordIds = await _service.fetchAppUserDeckOrderDocument(_appBloc.userId, greDeck.id);
        final List<Word> allWords = greDeck.words;
        List<List<Word>> batches = [];
        for (var i = 0; i < allWords.length; i += 10) {
          final end = (i + 10 > allWords.length) ? allWords.length : i + 10;
          batches.add(allWords.sublist(i, end));
        }

        final List<List<Word>> resultsPerBatch = await Future.wait(
          batches
              .map((batch) => _service.fetchWordMeaningsFromWordList(batch, _appBloc.state.appUser.country))
              .toList(),
        );

        final List<Word> wordsWithMeaning = resultsPerBatch.expand((r) => r).toList();

        List<Word> deckOrderWords =
            deckOrderWordIds != null
                ? deckOrderWordIds.map((a) {
                  Word word = wordsWithMeaning.firstWhereOrNull((b) => b.id == a) ?? Word.empty;
                  return word;
                }).toList()
                : wordsWithMeaning;
        deckOrderWords.removeWhere((a) => a.isEmpty || a.meaning == null || a.example == null || a.example!.isEmpty);

        emit(
          state.copyWith(
            greDeck: greDeck,
            status: DeckStateStatus.success,
            wordList: deckOrderWords,
            currentWordIndex: 0,
            isMeaningLoading: false,
          ),
        );
      } catch (e) {
        log('$e');
        emit(state.copyWith(status: DeckStateStatus.error, isMeaningLoading: false));
      }
    } else {
      emit(state.copyWith(status: DeckStateStatus.error, isMeaningLoading: false));
    }
  }

  void _onMarkWorkAsKnownRequested(MarkWorkAsKnownRequested event, Emitter<DeckState> emit) async {
    _service.markWordAsKnow(_appBloc.userId, event.word);
    emit(state.copyWith(currentWordIndex: state.currentWordIndex + 1));
    add(ReorderDeckWithSRA(true));
  }

  void _onMarkWorkAsNotKnownRequested(MarkWorkAsNotKnownRequested event, Emitter<DeckState> emit) async {
    _service.markWordAsDoNotKnow(_appBloc.userId, event.word);
    emit(state.copyWith(currentWordIndex: state.currentWordIndex + 1));

    add(ReorderDeckWithSRA(false));
  }

  void _onReorderDeckWithSRA(ReorderDeckWithSRA event, Emitter<DeckState> emit) async {
    _service.saveDeckOrder(
      _appBloc.userId,
      state.wordList.sublist(state.currentWordIndex).map((a) => a.id).toList(),
      state.greDeck.id,
    );
  }

  void _onResetDeck(ResetDeck event, Emitter<DeckState> emit) async {
    emit(state.copyWith(status: DeckStateStatus.loading));
    await _service.resetDeck(_appBloc.userId, state.greDeck.words.map((a) => a.id).toList(), state.greDeck.id);
    add(InitializeDeckRequested(state.greDeck.id));
  }

  void _onLastSessionDataUpdate(LastSessionDataUpdate event, Emitter<DeckState> emit) async {
    _service.updateLastSessionData(
      _appBloc.userId,
      state.greDeck,
      event.viewed,
      resetLastSession: event.resetLastSession,
    );
  }
}
