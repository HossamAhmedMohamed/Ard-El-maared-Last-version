import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'setup_merchant_social_media_state.dart';

class SetupMerchantSocialMediaCubit
    extends Cubit<SetupMerchantSocialMediaState> {
  SetupMerchantSocialMediaCubit(this.merchantAuthRepo)
      : super(SetupMerchantSocialMediaInitial());

  final MerchantAuthRepo merchantAuthRepo;

  Future<void> setupAll({
    required FormData imagesData,
    required Map<String, dynamic> socialData,
  }) async {
    final merchantId = await sl<SecureCacheHelper>().getData(key: 'merchantId');

    emit(SetupMerchantImagesLoading());

    // -------- STEP 1: Upload Images --------
    final imagesResult = await merchantAuthRepo.setupMerchantImages(
      data: imagesData,
      merchantId: merchantId ?? "",
    );

    if (isClosed) return;

    return imagesResult.fold(
      (l) {
        emit(SetupMerchantImagesError(l));
      },
      (r) async {
        // -------- STEP 2: Upload Social Media --------
        emit(SetupMerchantSocialMediaLoading());

        final socialResult = await merchantAuthRepo.setupMerchantSocialMedia(
          data: socialData,
          merchantId: merchantId ?? "",
        );

        if (isClosed) return;

        socialResult.fold(
          (l) => emit(SetupMerchantSocialMediaError(l)),
          (r) => emit(SetupMerchantAllSuccess()),
        );
      },
    );
  }
}
