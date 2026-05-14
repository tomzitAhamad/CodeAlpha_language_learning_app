import '../../domain/entities/flashcard_entity.dart';

class FlashcardModel extends FlashcardEntity {
  FlashcardModel({
    required super.word,
    required super.meaning,
    required super.example,
  });

  factory FlashcardModel.fromJson(Map<String, dynamic> json) {
    return FlashcardModel(
      word: json['word'],
      meaning: json['meaning'],
      example: json['example'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'word': word, 'meaning': meaning, 'example': example};
  }
}
