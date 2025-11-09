import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/app/app_bloc.dart';
import 'package:gre_prep/models/app_word_activity_model.dart';
import 'package:gre_prep/models/deck_model.dart';
import 'package:gre_prep/models/last_session.dart';
import 'package:gre_prep/models/word_model.dart';

import '../../services/app_service.dart';

part 'deck_event.dart';
part 'deck_state.dart';

class DeckBloc extends Bloc<DeckEvent, DeckState> {
  final AppBloc _appBloc;
  final AppService _service;

  // Spaced Repetition Algorithm Configuration
  static const int _quickRepeatPosition = 3; // First repeat: 3 cards later
  static const double _mediumRepeatPercent = 0.20; // Second repeat: 20% of queue
  static const double _longRepeatPercent = 0.50; // Third repeat: 50% of queue
  static const double _dontKnowRepeatPercent = 0.05; // Don't know: 5% of queue, min 2, max 5
  static const int _sessionGapHours = 48; // Review threshold for returning users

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
        // Fetch saved deck order and user activity data
        final deckOrderFuture = _service.fetchAppUserDeckOrderDocument(_appBloc.userId, greDeck.id);
        final activityFuture = _service.fetchAppUserWordActivityDocument(_appBloc.userId);

        final results = await Future.wait([deckOrderFuture, activityFuture]);
        List<String>? deckOrderWordIds = results[0] as List<String>?;
        final (Map<String, AppWordActivity> wordActivities, LastSession lastSession) =
            results[1] as (Map<String, AppWordActivity>, LastSession);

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

        // Check for session gap and apply review if needed
        deckOrderWords = _applySessionGapReview(deckOrderWords, lastSession, wordActivities, greDeck.id);

        emit(
          state.copyWith(
            greDeck: greDeck,
            status: DeckStateStatus.success,
            wordList: deckOrderWords,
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
    add(ReorderDeckWithSRA(word: state.wordList[0], reps: event.reps));
    _service.markWordAsKnow(_appBloc.userId, state.wordList[0]);
  }

  void _onMarkWorkAsNotKnownRequested(MarkWorkAsNotKnownRequested event, Emitter<DeckState> emit) async {
    add(ReorderDeckWithSRA(word: state.wordList[0], reps: 0));
    _service.markWordAsDoNotKnow(_appBloc.userId, state.wordList[0]);
  }

  void _onReorderDeckWithSRA(ReorderDeckWithSRA event, Emitter<DeckState> emit) async {
    // Remove the current card from the queue (it's at position 0)
    List<Word> currentWordListOrder = state.wordList.length > 1 ? state.wordList.sublist(1).toList() : [];

    // Calculate reinsert position based on current queue size (not original deck size)
    int newOccurrenceIndex = _calculateReinsertPosition(event.reps, currentWordListOrder.length);

    // If not mastered (index != -1), reinsert the word at calculated position
    if (newOccurrenceIndex != -1) {
      currentWordListOrder.insert(newOccurrenceIndex, event.word);
    }

    // Persist the updated deck order
    _service.saveDeckOrder(_appBloc.userId, currentWordListOrder.map((a) => a.id).toList(), state.greDeck.id);
    emit(state.copyWith(wordList: currentWordListOrder));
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

  /// Calculates the reinsert position for a word based on its repetition count
  /// Uses dynamic spacing that scales with current queue size for optimal learning
  int _calculateReinsertPosition(int reps, int currentQueueLength) {
    // Edge case: if queue is empty or has only 1 card, put at end
    // This prevents consecutive repetition of the last remaining word
    if (currentQueueLength <= 1) {
      return currentQueueLength;
    }

    int rawPosition;

    if (reps == 0) {
      // Don't know: Insert soon, but scale with queue size
      // 5% of queue, minimum 2, maximum 5
      rawPosition = (currentQueueLength * _dontKnowRepeatPercent).round();
      rawPosition = rawPosition.clamp(2, 5);
    } else if (reps == 1) {
      // First successful repeat: Very quick (fights immediate forgetting)
      rawPosition = _quickRepeatPosition;
    } else if (reps == 2) {
      // Second successful repeat: Medium interval (20% of queue)
      rawPosition = (currentQueueLength * _mediumRepeatPercent).round();
      // Ensure minimum spacing of at least 1 card
      rawPosition = rawPosition < 1 ? 1 : rawPosition;
    } else if (reps == 3) {
      // Third successful repeat: Long interval (50% of queue)
      rawPosition = (currentQueueLength * _longRepeatPercent).round();
      // Ensure minimum spacing of at least 1 card
      rawPosition = rawPosition < 1 ? 1 : rawPosition;
    } else {
      // Mastered (reps >= 4): Remove from queue
      return -1;
    }

    // Clamp position to not exceed queue length
    return rawPosition.clamp(0, currentQueueLength);
  }

  /// Applies session gap review for returning users
  /// If more than 48 hours have passed since last session, partially-learned words
  /// are moved to the front for a quick refresher before continuing the deck
  List<Word> _applySessionGapReview(
    List<Word> deckOrderWords,
    LastSession lastSession,
    Map<String, AppWordActivity> wordActivities,
    String currentDeckId,
  ) {
    // Only apply if this is the same deck user was working on
    if (lastSession.deckId != currentDeckId || lastSession.lastActivity == null) {
      return deckOrderWords;
    }

    // Check if session gap exceeds threshold
    final now = DateTime.now();
    final hoursSinceLastSession = now.difference(lastSession.lastActivity!).inHours;

    if (hoursSinceLastSession < _sessionGapHours) {
      return deckOrderWords; // No gap, continue normally
    }

    // Find all words that have been partially learned (reps >= 1, < 4)
    List<Word> wordsToReview = [];
    List<Word> remainingWords = [];

    for (final word in deckOrderWords) {
      final activity = wordActivities[word.id];
      final reps = activity?.reps ?? 0;

      // Partially learned words (seen before but not mastered)
      if (reps >= 1 && reps < 4) {
        wordsToReview.add(word);
      } else {
        remainingWords.add(word);
      }
    }

    // If there are words to review, prepend them to the front
    if (wordsToReview.isNotEmpty) {
      log(
        'Session gap detected: ${hoursSinceLastSession}h. Reviewing ${wordsToReview.length} partially-learned words.',
      );
      return [...wordsToReview, ...remainingWords];
    }

    return deckOrderWords;
  }
}
