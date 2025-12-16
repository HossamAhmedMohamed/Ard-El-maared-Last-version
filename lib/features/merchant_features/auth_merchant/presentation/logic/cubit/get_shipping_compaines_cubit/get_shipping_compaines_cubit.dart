import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/models/get_all_shippinh_model/get_all_shipping_model.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_shipping_compaines_state.dart';

class GetShippingCompainesCubit extends Cubit<GetShippingCompainesState> {
  GetShippingCompainesCubit(this.merchantAuthRepo)
    : super(GetShippingCompainesInitial());
  final MerchantAuthRepo merchantAuthRepo;

  Future<void> getShippingCompaines(
      { required String countryCode})
   async {
    if (isClosed) return;
    emit(GetShippingCompainesLoading());
    final result = await merchantAuthRepo.getAllShippingcompaines(
      countryCode: countryCode,
    );
    if (isClosed) return;
    result.fold(
      (l) => emit(GetShippingCompainesError(l)),
      (r) => emit(GetShippingCompainesLoaded(r)),
    );
  }
}
