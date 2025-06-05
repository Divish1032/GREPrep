part of 'deck_bloc.dart';

enum DeckStateStatus { init, loading, success, error }

class DeckState extends Equatable {
  final String deckId;
  final CardSwiperController controller;
  final Deck greDeck;
  final DeckStateStatus status;
  final List<Word> wordList;
  final int currentWordIndex;
  final bool isMeaningLoading;

  const DeckState({
    required this.controller,
    required this.wordList,
    this.greDeck = Deck.empty,
    this.deckId = '',
    this.status = DeckStateStatus.loading,
    this.currentWordIndex = 0,
    this.isMeaningLoading = false,
  });

  @override
  List<Object> get props => [greDeck, deckId, status, wordList, currentWordIndex, controller, isMeaningLoading];

  DeckState copyWith({
    Deck? greDeck,
    String? deckId,
    int? currentWordIndex,
    DeckStateStatus? status,
    List<Word>? wordList,
    bool? isMeaningLoading,
  }) {
    return DeckState(
      controller: controller,
      currentWordIndex: currentWordIndex ?? this.currentWordIndex,
      deckId: deckId ?? this.deckId,
      wordList: wordList ?? this.wordList,
      greDeck: greDeck ?? this.greDeck,
      status: status ?? this.status,
      isMeaningLoading: isMeaningLoading ?? this.isMeaningLoading,
    );
  }
}
