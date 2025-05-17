part of 'deck_bloc.dart';

enum DeckStateStatus { init, loading, success, error }

class DeckState extends Equatable {
  final CardSwiperController controller;
  final Deck deck;
  final DeckStateStatus status;
  final Queue<String> wordQueue;

  const DeckState({
    required this.controller,
    required this.wordQueue,
    this.deck = Deck.empty,
    this.status = DeckStateStatus.loading,
  });

  @override
  List<Object> get props => [deck, status, wordQueue, controller];

  DeckState copyWith({Deck? deck, DeckStateStatus? status, Queue<String>? wordQueue}) {
    return DeckState(
      controller: controller,
      wordQueue: wordQueue ?? this.wordQueue,
      deck: deck ?? this.deck,
      status: status ?? this.status,
    );
  }
}
