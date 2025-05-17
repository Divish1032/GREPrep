part of 'deck_bloc.dart';

abstract class DeckEvent {
  const DeckEvent();
}

class InitializeDeckRequested extends DeckEvent {
  final String deckId;

  const InitializeDeckRequested(this.deckId);
}

class MarkWorkAsKnownRequested extends DeckEvent {
  final Word word;

  MarkWorkAsKnownRequested(this.word);
}

class MarkWorkAsNotKnownRequested extends DeckEvent {
  final Word word;

  MarkWorkAsNotKnownRequested(this.word);
}

class ReorderDeckWithSRA extends DeckEvent {
  ReorderDeckWithSRA();
}
