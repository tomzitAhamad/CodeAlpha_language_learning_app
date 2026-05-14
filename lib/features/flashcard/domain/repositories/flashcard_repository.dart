import '../entities/flashcard_entity.dart';

abstract class FlashcardRepository {
  List<FlashcardEntity> getFlashcards();
}
