part of 'delete_merchant_product_cubit.dart';

sealed class DeleteMerchantProductState {}

final class DeleteMerchantProductInitial extends DeleteMerchantProductState {}

final class DeleteMerchantProductLoading extends DeleteMerchantProductState {}

final class DeleteMerchantProductSuccess extends DeleteMerchantProductState {
  final dynamic data;
  DeleteMerchantProductSuccess({required this.data});
}

final class DeleteMerchantProductFailure extends DeleteMerchantProductState {
  final ApiErrorModel error;
  DeleteMerchantProductFailure({required this.error});
}
