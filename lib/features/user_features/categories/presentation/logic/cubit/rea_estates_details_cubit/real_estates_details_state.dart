part of 'real_estates_details_cubit.dart';

sealed class RealEstatesDetailsState {}

final class RealEstatesDetailsInitial extends RealEstatesDetailsState {}

final class RealEstatesDetailsLoading extends RealEstatesDetailsState {}

final class RealEstatesDetailsLoaded extends RealEstatesDetailsState {
  final RealEstatesDetailsItemModel realEstateDetailsItem;
  RealEstatesDetailsLoaded({required this.realEstateDetailsItem});
}

final class RealEstatesDetailsError extends RealEstatesDetailsState {
  final ApiErrorModel error;
  RealEstatesDetailsError({required this.error});
}
