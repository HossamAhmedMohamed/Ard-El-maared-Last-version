part of 'competitons_details_cubit.dart';

sealed class CompetitonsDetailsState {}

final class CompetitonsDetailsInitial extends CompetitonsDetailsState {}

final class CompetitonsDetailsLoading extends CompetitonsDetailsState {}

final class CompetitonsDetailsLoaded extends CompetitonsDetailsState {
  final CompetitionsResponseModel competitions;
  CompetitonsDetailsLoaded({required this.competitions});
}

final class CompetitonsDetailsError extends CompetitonsDetailsState {
  final ApiErrorModel error;
  CompetitonsDetailsError({required this.error});
}
