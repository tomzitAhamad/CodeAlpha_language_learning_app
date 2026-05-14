import '../entities/quiz_entity.dart';

abstract class QuizRepository {
  List<QuizEntity> getQuizQuestions();
}
