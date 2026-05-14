import '../models/quiz_model.dart';

class LocalQuizData {
  static List<QuizModel> quizzes = [
    QuizModel(
      question: "What is the meaning of Bonjour?",
      options: ["Hello", "Goodbye", "Please", "Sorry"],
      correctAnswer: "Hello",
    ),

    QuizModel(
      question: "What is the meaning of Merci?",
      options: ["Thank you", "Welcome", "Good night", "Morning"],
      correctAnswer: "Thank you",
    ),

    QuizModel(
      question: "Apple is a?",
      options: ["Fruit", "Animal", "Country", "Vehicle"],
      correctAnswer: "Fruit",
    ),
  ];
}
