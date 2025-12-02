part of 'get_all_sub_categories_cubit.dart';

sealed class GetAllSubCategoriesState {}

final class GetAllSubCategoriesInitial extends GetAllSubCategoriesState {}

final class GetAllSubCategoriesLoading extends GetAllSubCategoriesState {}

final class GetAllSubCategoriesLoaded extends GetAllSubCategoriesState {
  final List<GetAllSubCategoriesModel> subCategoriesList;
  GetAllSubCategoriesLoaded(this.subCategoriesList);
}

final class GetAllSubCategoriesError extends GetAllSubCategoriesState {
  final ApiErrorModel error;
  GetAllSubCategoriesError(this.error);
}
