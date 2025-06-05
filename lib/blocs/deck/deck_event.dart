part of 'deck_bloc.dart';

abstract class DeckEvent {
  const DeckEvent();
}

class InitializeDeckRequested extends DeckEvent {
  final String deckId;

  const InitializeDeckRequested(this.deckId);
}

class MarkWorkAsKnownRequested extends DeckEvent {
  final int reps;

  MarkWorkAsKnownRequested(this.reps);
}

class MarkWorkAsNotKnownRequested extends DeckEvent {
  MarkWorkAsNotKnownRequested();
}

class LastSessionDataUpdate extends DeckEvent {
  final int viewed;
  final bool resetLastSession;

  LastSessionDataUpdate(this.viewed, {this.resetLastSession = false});
}

class ReorderDeckWithSRA extends DeckEvent {
  final Word word;
  final int reps;

  ReorderDeckWithSRA({required this.reps, required this.word});
}

class ResetDeck extends DeckEvent {
  ResetDeck();
}
