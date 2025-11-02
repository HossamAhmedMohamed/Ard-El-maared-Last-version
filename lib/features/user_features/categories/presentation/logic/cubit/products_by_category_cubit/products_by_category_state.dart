part of 'products_by_category_cubit.dart';

sealed class ProductsByCategoryState {}

final class ProductsByCategoryInitial extends ProductsByCategoryState {}

final class ProductsByCategoryLoading extends ProductsByCategoryState {}


final class ProductsByCategoryLoaded extends ProductsByCategoryState {
  final List<ProductResponseModel> productsList;
  ProductsByCategoryLoaded({required this.productsList});
}

final class ProductsByCategoryError extends ProductsByCategoryState {
  final ApiErrorModel error;
  ProductsByCategoryError({required this.error});
}
