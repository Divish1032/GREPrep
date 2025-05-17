class LastSession {
  final String deckId;
  final String deckName;
  final int currentIndex; // 1-based index of the next word
  final int totalWords;
  final DateTime lastStudied;

  LastSession({
    required this.deckId,
    required this.deckName,
    required this.currentIndex,
    required this.totalWords,
    required this.lastStudied,
  });
}
