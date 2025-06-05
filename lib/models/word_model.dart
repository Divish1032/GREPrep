import 'package:equatable/equatable.dart';

class Word extends Equatable {
  final String id;
  final String text;
  final String? meaning;
  final String? customMeaning;
  final List<String>? example;

  const Word({required this.id, required this.text, this.meaning, this.example, this.customMeaning});

  @override
  List<Object?> get props => [id, text, meaning, example, customMeaning];

  static const empty = Word(id: '', text: '');

  bool get isEmpty => this == empty;

  bool get isNotEmpty => this != empty;

  Word copyWith({String? meaning, List<String>? example, String? customMeaning}) {
    return Word(
      id: id,
      text: text,
      meaning: meaning ?? this.meaning,
      example: example ?? this.example,
      customMeaning: customMeaning ?? this.customMeaning,
    );
  }
}
