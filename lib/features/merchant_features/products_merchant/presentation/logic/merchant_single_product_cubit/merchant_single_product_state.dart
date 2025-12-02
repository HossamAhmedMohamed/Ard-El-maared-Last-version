part of 'merchant_single_product_cubit.dart';

sealed class MerchantSingleProductState {}

final class MerchantSingleProductInitial extends MerchantSingleProductState {}

final class MerchantSingleProductLoading extends MerchantSingleProductState {}

final class MerchantSingleProductLoaded extends MerchantSingleProductState {
  MerchantSingleProductLoaded({required this.product});
  final MerchantSingleProductModel product;
}

final class MerchantSingleProductError extends MerchantSingleProductState {
  MerchantSingleProductError({required this.error});
  final ApiErrorModel error;
}
