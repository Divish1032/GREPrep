import 'package:equatable/equatable.dart';

class Word extends Equatable {
  final String id;
  final String text;

  const Word({required this.id, required this.text});

  @override
  List<Object> get props => [id, text];
}
