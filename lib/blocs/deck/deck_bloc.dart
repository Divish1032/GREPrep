import 'dart:collection';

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
  final String userId = 'Z5ZYguQ3nqjqSApQxZaH';

  DeckBloc(this._appBloc, this._service)
    : super(DeckState(controller: CardSwiperController(), wordQueue: Queue<String>())) {
    on<InitializeDeckRequested>(_onInitializeDeckRequested);
    on<MarkWorkAsKnownRequested>(_onMarkWorkAsKnownRequested);
    on<MarkWorkAsNotKnownRequested>(_onMarkWorkAsNotKnownRequested);
    on<ReorderDeckWithSRA>(_onReorderDeckWithSRA);
  }

  void _onInitializeDeckRequested(InitializeDeckRequested event, Emitter<DeckState> emit) async {
    Deck? deck = _appBloc.state.decks.firstWhereOrNull((a) => a.id == event.deckId);

    emit(
      state.copyWith(
        deck: deck,
        status: DeckStateStatus.success,
        wordQueue: Queue<String>.of(deck?.words.map((a) => a.text) ?? []),
      ),
    );
  }

  void _onMarkWorkAsKnownRequested(MarkWorkAsKnownRequested event, Emitter<DeckState> emit) async {
    _service.markWordAsKnow(userId, event.word);
    add(ReorderDeckWithSRA());
  }

  void _onMarkWorkAsNotKnownRequested(MarkWorkAsNotKnownRequested event, Emitter<DeckState> emit) async {
    _service.markWordAsDoNotKnow(userId, event.word);
    add(ReorderDeckWithSRA());
  }

  void _onReorderDeckWithSRA(ReorderDeckWithSRA event, Emitter<DeckState> emit) async {}
}
