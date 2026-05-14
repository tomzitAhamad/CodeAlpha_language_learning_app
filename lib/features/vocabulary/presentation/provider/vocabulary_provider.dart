import 'package:flutter/material.dart';

import '../../data/repositories/vocabulary_repository_impl.dart';
import '../../domain/entities/vocabulary_entity.dart';

class VocabularyProvider extends ChangeNotifier {
  final repository = VocabularyRepositoryImpl();

  List<VocabularyEntity> vocabularyList = [];

  void loadVocabulary() {
    vocabularyList = repository.getVocabulary();

    notifyListeners();
  }
}
