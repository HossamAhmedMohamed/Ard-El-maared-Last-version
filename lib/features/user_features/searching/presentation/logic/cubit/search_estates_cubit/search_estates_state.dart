part of 'search_estates_cubit.dart';

sealed class SearchEstatesState {}

final class SearchEstatesInitial extends SearchEstatesState {}

final class SearchEstatesLoading extends SearchEstatesState {}

final class SearchEstatesLoaded extends SearchEstatesState {
  final List<RealEstateResponseModel> estates;
  SearchEstatesLoaded({required this.estates});
}

final class SearchEstatesError extends SearchEstatesState {
  final ApiErrorModel error;
  SearchEstatesError({required this.error});
}


