import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../data/repositories/flashcard_repository_impl.dart';
import '../../domain/entities/flashcard_entity.dart';
import '../../../../core/services/firebase_service.dart';

class FlashcardProvider extends ChangeNotifier {
  final repository = FlashcardRepositoryImpl();
  final firebaseService = FirebaseService();

  List<FlashcardEntity> flashcards = [];

  int currentIndex = 0;

  final Box learnedBox = Hive.box('learned_words');

  void loadFlashcards() {
    flashcards = repository.getFlashcards();

    notifyListeners();
  }

  FlashcardEntity get currentFlashcard => flashcards[currentIndex];

  void nextCard() {
    if (currentIndex < flashcards.length - 1) {
      currentIndex++;

      notifyListeners();
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      currentIndex--;

      notifyListeners();
    }
  }

  void markAsLearned(String word) async {
    learnedBox.put(word, true);

    await firebaseService.saveLearnedWord(word);

    notifyListeners();
  }

  bool isLearned(String word) {
    return learnedBox.get(word) == true;
  }
}
