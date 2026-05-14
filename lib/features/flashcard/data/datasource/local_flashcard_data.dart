import '../models/flashcard_model.dart';

class LocalFlashcardData {
  static List<FlashcardModel> flashcards = [
    FlashcardModel(
      word: "Bonjour",
      meaning: "Hello",
      example: "Bonjour mon ami",
    ),

    FlashcardModel(
      word: "Merci",
      meaning: "Thank you",
      example: "Merci beaucoup",
    ),

    FlashcardModel(
      word: "Au revoir",
      meaning: "Goodbye",
      example: "Au revoir à bientôt",
    ),
  ];
}
