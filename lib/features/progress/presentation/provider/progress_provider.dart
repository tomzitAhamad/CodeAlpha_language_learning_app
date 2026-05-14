import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ProgressProvider extends ChangeNotifier {
  int learnedWords = 0;

  List<dynamic> quizScores = [];

  int dailyStreak = 0;

  void loadProgress() {
    final learnedBox = Hive.box('learned_words');

    final quizBox = Hive.box('quiz_scores');

    learnedWords = learnedBox.keys.length;

    quizScores = quizBox.values.toList();

    calculateDailyStreak();

    notifyListeners();
  }

  double get averageScore {
    if (quizScores.isEmpty) {
      return 0;
    }

    int total = 0;

    for (var score in quizScores) {
      total += score as int;
    }

    return total / quizScores.length;
  }

  void calculateDailyStreak() {
    // temporary demo streak

    dailyStreak = 5;
  }
}
