import '../../domain/entities/flashcard_entity.dart';
import '../../domain/repositories/flashcard_repository.dart';

import '../datasource/local_flashcard_data.dart';

class FlashcardRepositoryImpl implements FlashcardRepository {
  @override
  List<FlashcardEntity> getFlashcards() {
    return LocalFlashcardData.flashcards;
  }
}
