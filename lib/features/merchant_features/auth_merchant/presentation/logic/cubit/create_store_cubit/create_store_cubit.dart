import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'create_store_state.dart';

class CreateStoreCubit extends Cubit<CreateStoreState> {
  CreateStoreCubit(this.merchantAuthRepo) : super(CreateStoreInitial());
  final MerchantAuthRepo merchantAuthRepo;

  Future<void> setupMerchantBasicInfo(Map<String, dynamic> data) async {
    final merchantId = await sl<SecureCacheHelper>().getData(key: 'merchantId');
    if (isClosed) return;
    emit(CreateStoreLoading());
    final result = await merchantAuthRepo.setupMerchantBasicInfo(
      data: data,
      merchantId: merchantId ?? "",
    );
    if (isClosed) return;
    result.fold(
      (l) => emit(CreateStoreError(l)),
      (r) => emit(CreateStoreSuccess(r)),
    );
  }
}
