// lib/features/user_features/competitions/data/models/user_answer_model.dart
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';

class UserAnswerModel {
  final String questionId;
  final String? selectedAnswerId; // for multiple_choice
  final String? fillAnswer; // for fill_in_the_blank
  final bool isCorrect;

  UserAnswerModel({
    required this.questionId,
    this.selectedAnswerId,
    this.fillAnswer,
    required this.isCorrect,
  });
}

class CompetitionResultModel {
  final int totalQuestions;
  final int correctAnswers;
  final List<QuestionResultModel> questionResults;

  CompetitionResultModel({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.questionResults,
  });

  double get scorePercentage => (correctAnswers / totalQuestions) * 100;
  
  bool get isPassing => scorePercentage >= 50;
}

class QuestionResultModel {
  final QuestionModel question;
  final String? userAnswer;
  final String correctAnswer;
  final bool isCorrect;

  QuestionResultModel({
    required this.question,
    this.userAnswer,
    required this.correctAnswer,
    required this.isCorrect,
  });
}