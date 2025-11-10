import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/models/tarweej_promoter_earning_products.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/repository/tarweej_promoter_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'promoter_tarwwj_product_state.dart';

class PromoterTarwwjProductCubit extends Cubit<PromoterTarwwjProductState> {
  PromoterTarwwjProductCubit(this.tarweejPromoterRepository)
    : super(PromoterTarwwjProductInitial());
  final TarweejPromoterRepository tarweejPromoterRepository;

  Future<void> getTarweegPromotersReportsEarning() async {
    final token = await sl<SecureCacheHelper>().getData(key: "accessToken");
    if (isClosed) return;
    emit(PromoterTarwwjProductLoading());
    final result = await tarweejPromoterRepository
        .getTarweegPromotersReportsEarning(token: token ?? "");
    if (isClosed) return;
    result.fold(
      (l) => emit(PromoterTarwwjProductError(l)),
      (r) => emit(PromoterTarwwjProductSuccess(r)),
    );
  }
}
