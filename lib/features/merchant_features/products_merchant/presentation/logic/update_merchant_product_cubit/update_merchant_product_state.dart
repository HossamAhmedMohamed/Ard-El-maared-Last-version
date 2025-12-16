part of 'update_merchant_product_cubit.dart';

sealed class UpdateMerchantProductState {}

final class UpdateMerchantProductInitial extends UpdateMerchantProductState {}

final class UpdateMerchantProductLoading extends UpdateMerchantProductState {}

final class UpdateMerchantProductSuccess extends UpdateMerchantProductState {
  final dynamic data;
  UpdateMerchantProductSuccess({required this.data});
}

final class UpdateMerchantProductFailure extends UpdateMerchantProductState {
  final ApiErrorModel error;
  UpdateMerchantProductFailure({required this.error});
}
