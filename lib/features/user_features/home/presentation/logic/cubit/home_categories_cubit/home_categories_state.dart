part of 'home_categories_cubit.dart';

sealed class HomeCategoriesState {}

final class HomeCategoriesInitial extends HomeCategoriesState {}

final class HomeCategoriesLoading extends HomeCategoriesState {}

final class HomeCategoriesSuccess extends HomeCategoriesState {
  final List<CategoryHomeModel> categories;
  HomeCategoriesSuccess({required this.categories});
}

final class HomeCategoriesFailure extends HomeCategoriesState  {
  final ApiErrorModel error;
  HomeCategoriesFailure({required this.error});
}
