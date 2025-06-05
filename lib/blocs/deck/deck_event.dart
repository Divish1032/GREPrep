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

class LastSessionDataUpdate extends DeckEvent {
  final int viewed;
  final bool resetLastSession;

  LastSessionDataUpdate(this.viewed, {this.resetLastSession = false});
}

class ReorderDeckWithSRA extends DeckEvent {
  final bool isWordMarkedKnown;

  ReorderDeckWithSRA(this.isWordMarkedKnown);
}

class ResetDeck extends DeckEvent {
  ResetDeck();
}
