 import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_and_answers_model/user_answer_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'questions_state.dart';

class QuestionsCubit extends Cubit<QuestionsState> {
  QuestionsCubit(this.competition) : super(QuestionsInitial());
  final CompetitionsResponseModel competition;

  int currentQuestionIndex = 0;
  Map<String, dynamic> userAnswers = {}; // questionId: answer

  void answerMultipleChoice(String questionId, String answerId) {
    userAnswers[questionId] = answerId;
    emit(CompetitionInProgress(
      currentQuestionIndex: currentQuestionIndex,
      userAnswers: Map.from(userAnswers),
    ));
  }

  void answerFillInBlank(String questionId, String answer) {
    userAnswers[questionId] = answer.trim();
    emit(CompetitionInProgress(
      currentQuestionIndex: currentQuestionIndex,
      userAnswers: Map.from(userAnswers),
    ));
  }

  bool isQuestionAnswered(String questionId) {
    return userAnswers.containsKey(questionId) && 
           userAnswers[questionId] != null &&
           userAnswers[questionId].toString().isNotEmpty;
  }

  bool canSubmit() {
    return userAnswers.length == competition.questions.length &&
           competition.questions.every((q) => isQuestionAnswered(q.id));
  }

  CompetitionResultModel submitCompetition() {
    List<QuestionResultModel> questionResults = [];
    int correctAnswers = 0;

    for (var question in competition.questions) {
      bool isCorrect = false;
      String? userAnswer;
      String correctAnswer;

      if (question.type == 'multiple_choice') {
        final selectedAnswerId = userAnswers[question.id];
        final selectedAnswer = question.answers.firstWhere(
          (a) => a.id == selectedAnswerId,
          orElse: () => question.answers.first,
        );
        userAnswer = selectedAnswer.answerText;
        correctAnswer = question.answers
            .firstWhere((a) => a.isCorrect == true)
            .answerText;
        isCorrect = selectedAnswer.isCorrect ;
      } else {
        userAnswer = userAnswers[question.id]?.toString();
        correctAnswer = question.correctAnswer ?? '';
        isCorrect = userAnswer?.toLowerCase().trim() == 
                   correctAnswer.toLowerCase().trim();
      }

      if (isCorrect) correctAnswers++;

      questionResults.add(QuestionResultModel(
        question: question,
        userAnswer: userAnswer,
        correctAnswer: correctAnswer,
        isCorrect: isCorrect,
      ));
    }

    final result = CompetitionResultModel(
      totalQuestions: competition.questions.length,
      correctAnswers: correctAnswers,
      questionResults: questionResults,
    );

    emit(CompetitionCompleted(result));
    return result;
  }

  String? getSelectedAnswer(String questionId) {
    return userAnswers[questionId];
  }
}
