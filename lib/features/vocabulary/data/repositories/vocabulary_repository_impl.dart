import '../../domain/entities/vocabulary_entity.dart';
import '../../domain/repositories/vocabulary_repository.dart';

import '../datasource/local_vocabulary_data.dart';

class VocabularyRepositoryImpl implements VocabularyRepository {
  @override
  List<VocabularyEntity> getVocabulary() {
    return LocalVocabularyData.vocabulary;
  }
}
