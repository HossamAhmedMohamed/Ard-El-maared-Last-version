part of 'sub_categories_cubit.dart';

sealed class SubCategoriesState {}

final class SubCategoriesInitial extends SubCategoriesState {}

final class SubCategoriesLoading extends SubCategoriesState {}

final class SubCategoriesLoaded extends SubCategoriesState {
  final List<SubCategoriesModel> subCategoriesList;
  SubCategoriesLoaded({required this.subCategoriesList});
}

final class SubCategoriesError extends SubCategoriesState {
  final ApiErrorModel error;
  SubCategoriesError({required this.error});
}
