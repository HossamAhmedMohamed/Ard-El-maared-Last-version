part of 'home_brands_cubit.dart';

sealed class HomeBrandsState {}

final class HomeBrandsInitial extends HomeBrandsState {}

final class HomeBrandsLoading extends HomeBrandsState {}

final class HomeBrandsLoaded extends HomeBrandsState {
  final List<BrandResponseModel> brands;

  HomeBrandsLoaded({required this.brands});
}

final class HomeBrandsError extends HomeBrandsState {
  final ApiErrorModel error;

  HomeBrandsError({required this.error});
}
