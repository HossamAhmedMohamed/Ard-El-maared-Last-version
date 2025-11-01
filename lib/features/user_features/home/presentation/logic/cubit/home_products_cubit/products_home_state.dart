part of 'products_home_cubit.dart';

sealed class ProductsHomeState {}

final class ProductsHomeInitial extends ProductsHomeState {}

final class ProductsHomeLoading extends ProductsHomeState {}

final class ProductsHomeSuccess extends ProductsHomeState {
  final List<ProductResponseModel> productsList;
  ProductsHomeSuccess({required this.productsList});
}

final class ProductsHomeError extends ProductsHomeState {
  final ApiErrorModel error;
  ProductsHomeError({required this.error});
}
