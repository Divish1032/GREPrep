import 'package:equatable/equatable.dart';

class AppWordActivity extends Equatable {
  final String wordId;
  final int reps;
  final bool viewed;

  @override
  List<Object> get props => [wordId, reps, viewed];

  const AppWordActivity({required this.wordId, required this.reps, required this.viewed});

  static const empty = AppWordActivity(wordId: '', reps: 0, viewed: false);

  bool get isEmpty => this == empty;
  bool get isNotEmpty => this != empty;

  Map<String, dynamic> toMap() {
    return {'wordId': wordId, 'reps': reps, 'viewed': viewed};
  }

  factory AppWordActivity.fromMap(Map<String, dynamic> map, String wordId) {
    int reps = map['reps'] ?? 0;
    bool viewed = map['viewed'] ?? false;

    if (wordId.isEmpty) return empty;

    return AppWordActivity(wordId: wordId, reps: reps, viewed: viewed);
  }
}
