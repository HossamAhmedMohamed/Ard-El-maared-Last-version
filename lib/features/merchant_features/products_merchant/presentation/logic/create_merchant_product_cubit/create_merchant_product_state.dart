part of 'create_merchant_product_cubit.dart';

sealed class CreateMerchantProductState {}

final class CreateMerchantProductInitial extends CreateMerchantProductState {}

final class CreateMerchantProductLoading extends CreateMerchantProductState {}

final class CreateMerchantProductSuccess extends CreateMerchantProductState {
  final dynamic response;
  CreateMerchantProductSuccess({required this.response});
}

final class CreateMerchantProductFailure extends CreateMerchantProductState {
  final ApiErrorModel error;
  CreateMerchantProductFailure({required this.error});
}
