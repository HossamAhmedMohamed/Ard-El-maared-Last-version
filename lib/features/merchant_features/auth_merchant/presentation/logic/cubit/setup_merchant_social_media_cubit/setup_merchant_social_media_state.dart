part of 'setup_merchant_social_media_cubit.dart';

sealed class SetupMerchantSocialMediaState {}

final class SetupMerchantSocialMediaInitial
    extends SetupMerchantSocialMediaState {}

final class SetupMerchantSocialMediaLoading
    extends SetupMerchantSocialMediaState {}

final class SetupMerchantSocialMediaSuccess
    extends SetupMerchantSocialMediaState {
  final dynamic data;
  SetupMerchantSocialMediaSuccess(this.data);
}

final class SetupMerchantSocialMediaError
    extends SetupMerchantSocialMediaState {
  final ApiErrorModel error;
  SetupMerchantSocialMediaError(this.error);
}

final class SetupMerchantImagesLoading extends SetupMerchantSocialMediaState {}

final class SetupMerchantImagesSuccess extends SetupMerchantSocialMediaState {
  final dynamic data;
  SetupMerchantImagesSuccess(this.data);
}

final class SetupMerchantImagesError extends SetupMerchantSocialMediaState {
  final ApiErrorModel error;
  SetupMerchantImagesError(this.error);
}

class SetupMerchantAllSuccess extends SetupMerchantSocialMediaState {}

