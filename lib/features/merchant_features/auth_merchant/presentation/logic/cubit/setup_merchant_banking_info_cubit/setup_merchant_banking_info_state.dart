part of 'setup_merchant_banking_info_cubit.dart';

sealed class SetupMerchantBankingInfoState {}

final class SetupMerchantBankingInfoInitial extends SetupMerchantBankingInfoState {}

final class SetupMerchantBankingInfoLoading extends SetupMerchantBankingInfoState {}

final class SetupMerchantBankingInfoSuccess extends SetupMerchantBankingInfoState {
  final dynamic data;
  SetupMerchantBankingInfoSuccess(this.data);
}

final class SetupMerchantBankingInfoError extends SetupMerchantBankingInfoState {
  final ApiErrorModel error;
  SetupMerchantBankingInfoError(this.error);
}
