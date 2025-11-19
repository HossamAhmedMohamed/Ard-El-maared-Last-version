part of 'questions_cubit.dart';

sealed class QuestionsState {}

final class QuestionsInitial extends QuestionsState {}


class CompetitionInProgress extends QuestionsState {
  final int currentQuestionIndex;
  final Map<String, dynamic> userAnswers;
  
  CompetitionInProgress({
    required this.currentQuestionIndex,
    required this.userAnswers,
  });
}

class CompetitionCompleted extends QuestionsState {
  final CompetitionResultModel result;
  
  CompetitionCompleted(this.result);
}