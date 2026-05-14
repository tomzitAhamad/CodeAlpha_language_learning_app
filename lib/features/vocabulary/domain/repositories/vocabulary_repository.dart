import '../entities/vocabulary_entity.dart';

abstract class VocabularyRepository {
  List<VocabularyEntity> getVocabulary();
}
