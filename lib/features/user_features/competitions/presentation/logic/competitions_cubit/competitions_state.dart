part of 'competitions_cubit.dart';

sealed class CompetitionsState {}

final class CompetitionsInitial extends CompetitionsState {}

final class CompetitionsLoading extends CompetitionsState {}

final class CompetitionsLoaded extends CompetitionsState {
  final List<CompetitionsResponseModel> competitionsList;
  CompetitionsLoaded({required this.competitionsList});
}

final class CompetitionsError extends CompetitionsState {
  final ApiErrorModel error;
  CompetitionsError({required this.error});
}
