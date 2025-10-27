import 'package:equatable/equatable.dart';

class LastSession extends Equatable {
  final String deckId;
  final String deckName;
  final int viewed;
  final int totalWords;
  final DateTime? lastActivity;

  const LastSession({
    required this.deckId,
    required this.deckName,
    this.viewed = 0,
    this.totalWords = 0,
    this.lastActivity,
  });

  @override
  List<Object?> get props => [deckId, deckName, viewed, totalWords, lastActivity];

  static const empty = LastSession(deckId: '', deckName: '');

  bool get isEmpty => this == empty;

  bool get isNotEmpty => this != empty;

  factory LastSession.fromMap(Map<String, dynamic> map) {
    if (map.isEmpty) return empty;

    String deckId = map['deckId'] ?? '';
    String deckName = map['deckName'] ?? '';
    int viewed = map['viewed'] ?? 0;
    int totalWords = map['totalWords'] ?? 0;
    DateTime? lastActivity = map['lastActivity']?.toDate();

    if (deckId.isEmpty || deckName.isEmpty || totalWords == 0 || viewed == 0) return empty;

    return LastSession(
      deckId: deckId,
      deckName: deckName,
      viewed: viewed,
      totalWords: totalWords,
      lastActivity: lastActivity,
    );
  }
}
