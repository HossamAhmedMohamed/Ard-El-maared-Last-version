part of 'get_merchant_products_cubit.dart';

sealed class GetMerchantProductsState {}

final class GetMerchantProductsInitial extends GetMerchantProductsState {}

final class GetMerchantProductsLoading extends GetMerchantProductsState {}

final class GetMerchantProductsSuccess extends GetMerchantProductsState {
  final List<MerchantProductsModel> products;
  GetMerchantProductsSuccess(this.products);
}

final class GetMerchantProductsError extends GetMerchantProductsState {
  final ApiErrorModel error;
  GetMerchantProductsError(this.error);
}
