part of 'merchant_register_cubit.dart';

sealed class MerchantRegisterState {}

final class MerchantRegisterInitial extends MerchantRegisterState {}

final class MerchantRegisterLoading extends MerchantRegisterState {}

final class MerchantRegisterSuccess extends MerchantRegisterState {
  final dynamic data;
  MerchantRegisterSuccess(this.data);
}

final class MerchantRegisterError extends MerchantRegisterState {
  final ApiErrorModel error;
  MerchantRegisterError(this.error);
}
