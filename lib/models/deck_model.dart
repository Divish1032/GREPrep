import 'package:equatable/equatable.dart';

import 'word_model.dart';

class Deck extends Equatable {
  final String id;
  final String deckName;
  final List<Word> words;
  final int sequenceOrder;
  final int wordCount;

  const Deck({
    required this.id,
    required this.deckName,
    required this.words,
    required this.wordCount,
    required this.sequenceOrder,
  });

  @override
  List<Object> get props => [id, deckName, words, sequenceOrder, wordCount];

  static const empty = Deck(id: '', deckName: '', words: [], wordCount: 0, sequenceOrder: 1);

  bool get isEmpty => this == empty;

  bool get isNotEmpty => this != empty;

  factory Deck.fromMap(Map<String, dynamic> map) {
    if (map.isEmpty) return empty;

    String id = map['deckId'] ?? '';
    String deckName = map['deckName'] ?? '';
    int sequenceOrder = map['sequenceOrder'] ?? 999;
    int wordCount = map['wordCount'] ?? 0;
    List wordsRaw = map['words'] ?? [];
    List<Word> words = wordsRaw.map((a) => Word(id: a['id'] ?? '', text: a['word'] ?? '')).toList();
    words.removeWhere((a) => a.id.isEmpty || a.text.isEmpty);

    if (id.isEmpty || words.isEmpty || deckName.isEmpty) return empty;

    return Deck(id: id, deckName: deckName, words: words, sequenceOrder: sequenceOrder, wordCount: wordCount);
  }

  Deck copyWith({List<Word>? words}) {
    return Deck(
      id: id,
      deckName: deckName,
      sequenceOrder: sequenceOrder,
      wordCount: wordCount,
      words: words ?? this.words,
    );
  }
}
