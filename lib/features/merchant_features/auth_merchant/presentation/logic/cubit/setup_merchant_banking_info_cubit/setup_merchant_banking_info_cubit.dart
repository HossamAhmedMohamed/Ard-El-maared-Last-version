import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'setup_merchant_banking_info_state.dart';

class SetupMerchantBankingInfoCubit extends Cubit<SetupMerchantBankingInfoState> {
  SetupMerchantBankingInfoCubit(this.merchantAuthRepo) : super(SetupMerchantBankingInfoInitial());
  final MerchantAuthRepo merchantAuthRepo;

  Future<void> setupMerchantBankingInfo({required Map<String, dynamic> data}) async {
    final merchantId = await sl<SecureCacheHelper>().getData(key: 'merchantId');
    if (isClosed) return;
    emit(SetupMerchantBankingInfoLoading());
    final result = await merchantAuthRepo.setupMerchantBankingInfo(
      data: data,
      merchantId: merchantId ?? "",
    );
    if (isClosed) return;
    result.fold(
      (l) => emit(SetupMerchantBankingInfoError(l)),
      (r) => emit(SetupMerchantBankingInfoSuccess(r)),
    );
  }
}
