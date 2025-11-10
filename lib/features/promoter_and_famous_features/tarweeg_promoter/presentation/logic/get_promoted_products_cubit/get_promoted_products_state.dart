part of 'get_promoted_products_cubit.dart';

sealed class GetPromotedProductsState {}

final class GetPromotedProductsInitial extends GetPromotedProductsState {}

final class GetPromotedProductsLoading extends GetPromotedProductsState {}



final class GetPromotedProductsSuccess extends GetPromotedProductsState {
  final List<ProductResponseModel> productsList;
  GetPromotedProductsSuccess(this.productsList);
}

final class GetPromotedProductsError extends GetPromotedProductsState {
  final ApiErrorModel apiErrorModel;
  GetPromotedProductsError(this.apiErrorModel);
}
