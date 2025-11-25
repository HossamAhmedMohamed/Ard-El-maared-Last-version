import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'merchant_register_state.dart';

class MerchantRegisterCubit extends Cubit<MerchantRegisterState> {
  MerchantRegisterCubit(this.merchantAuthRepo)
    : super(MerchantRegisterInitial());
  final MerchantAuthRepo merchantAuthRepo;

  Future<void> registerMerchant(Map<String, dynamic> data) async {
    if (isClosed) return;
    emit(MerchantRegisterLoading());
    final result = await merchantAuthRepo.registerMerchant(data);
    if (isClosed) return;
    result.fold((l) => emit(MerchantRegisterError(l)), (r) async {
      await sl<SecureCacheHelper>().saveData(
        key: "merchantId",
        value: r["merchantId"],
      );

      emit(MerchantRegisterSuccess(r));
    });
  }
}
