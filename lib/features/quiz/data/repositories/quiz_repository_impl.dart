import '../../domain/entities/quiz_entity.dart';
import '../../domain/repositories/quiz_repository.dart';

import '../datasource/local_quiz_data.dart';

class QuizRepositoryImpl implements QuizRepository {
  @override
  List<QuizEntity> getQuizQuestions() {
    return LocalQuizData.quizzes;
  }
}
