import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../data/repositories/quiz_repository_impl.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../../../core/services/firebase_service.dart';

class QuizProvider extends ChangeNotifier {
  final repository = QuizRepositoryImpl();

  final firebaseService = FirebaseService();

  List<QuizEntity> quizzes = [];

  int currentQuestionIndex = 0;

  int score = 0;

  int timer = 15;

  Timer? quizTimer;

  final Box scoreBox = Hive.box('quiz_scores');

  void loadQuiz() {
    quizzes = repository.getQuizQuestions();

    quizzes.shuffle(Random());

    startTimer();

    notifyListeners();
  }

  QuizEntity get currentQuiz => quizzes[currentQuestionIndex];

  void checkAnswer(String answer) {
    if (answer == currentQuiz.correctAnswer) {
      score++;
    }

    nextQuestion();
  }

  void nextQuestion() {
    if (currentQuestionIndex < quizzes.length - 1) {
      currentQuestionIndex++;

      timer = 15;

      notifyListeners();
    } else {
      saveScore();
    }
  }

  void startTimer() {
    quizTimer?.cancel();

    quizTimer = Timer.periodic(const Duration(seconds: 1), (timerInstance) {
      if (timer > 0) {
        timer--;

        notifyListeners();
      } else {
        nextQuestion();
      }
    });
  }

  void saveScore() async {
    scoreBox.add(score);

    await firebaseService.saveQuizScore(score);

    quizTimer?.cancel();

    notifyListeners();
  }

  bool get isFinished => currentQuestionIndex == quizzes.length - 1;
}
