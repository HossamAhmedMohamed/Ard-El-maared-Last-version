part of 'search_products_cubit.dart';

sealed class SearchProductsState {}

final class SearchProductsInitial extends SearchProductsState {}

final class SearchProductsLoading extends SearchProductsState {}

final class SearchProductsLoaded extends SearchProductsState {
  final List<ProductResponseModel> productsList;
  SearchProductsLoaded(this.productsList);
}

final class SearchProductsError extends SearchProductsState {
  final ApiErrorModel error;
  SearchProductsError(this.error);
}
