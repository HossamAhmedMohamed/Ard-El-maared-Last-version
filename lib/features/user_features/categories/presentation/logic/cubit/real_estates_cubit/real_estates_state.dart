part of 'real_estates_cubit.dart';

sealed class RealEstatesState {}

final class RealEstatesInitial extends RealEstatesState {}

final class RealEstatesLoading extends RealEstatesState {}

final class RealEstatesLoaded extends RealEstatesState {
  final List<RealEstateResponseModel> realEstatesList;
  RealEstatesLoaded({required this.realEstatesList});
}

final class RealEstatesError extends RealEstatesState {
  final ApiErrorModel error;
  RealEstatesError({required this.error});
}
