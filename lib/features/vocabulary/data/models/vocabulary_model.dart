import '../../domain/entities/vocabulary_entity.dart';

class VocabularyModel extends VocabularyEntity {
  VocabularyModel({
    required super.word,
    required super.meaning,
    required super.pronunciation,
    required super.example,
    required super.category,
  });

  factory VocabularyModel.fromJson(Map<String, dynamic> json) {
    return VocabularyModel(
      word: json['word'],
      meaning: json['meaning'],
      pronunciation: json['pronunciation'],
      example: json['example'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'meaning': meaning,
      'pronunciation': pronunciation,
      'example': example,
      'category': category,
    };
  }
}
