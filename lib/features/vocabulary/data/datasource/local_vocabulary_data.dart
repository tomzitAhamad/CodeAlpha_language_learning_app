import '../models/vocabulary_model.dart';

class LocalVocabularyData {
  static List<VocabularyModel> vocabulary = [
    VocabularyModel(
      word: "Hello",
      meaning: "A greeting",
      pronunciation: "heh-low",
      example: "Hello, how are you?",
      category: "Basic",
    ),

    VocabularyModel(
      word: "Apple",
      meaning: "A fruit",
      pronunciation: "ap-uhl",
      example: "I eat an apple daily.",
      category: "Food",
    ),

    VocabularyModel(
      word: "Beautiful",
      meaning: "Very attractive",
      pronunciation: "byoo-tuh-fuhl",
      example: "The garden is beautiful.",
      category: "Adjective",
    ),

    VocabularyModel(
      word: "Travel",
      meaning: "To go from one place to another",
      pronunciation: "trav-uhl",
      example: "I love to travel abroad.",
      category: "Verb",
    ),
  ];
}
