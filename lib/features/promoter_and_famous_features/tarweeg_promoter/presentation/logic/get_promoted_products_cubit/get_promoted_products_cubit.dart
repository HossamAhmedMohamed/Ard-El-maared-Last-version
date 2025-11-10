import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/repository/tarweej_promoter_repository.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_promoted_products_state.dart';

class GetPromotedProductsCubit extends Cubit<GetPromotedProductsState> {
  GetPromotedProductsCubit(this.tarweejPromoterRepository)
    : super(GetPromotedProductsInitial());
  final TarweejPromoterRepository tarweejPromoterRepository;

  Future<void> getPromotedProducts() async {
    final token = await sl<SecureCacheHelper>().getData(key: "accessToken");
    if (isClosed) return;
    emit(GetPromotedProductsLoading());
    final result = await tarweejPromoterRepository.getPromotedproducts(
      token: token ?? "",
    );
    if (isClosed) return;
    result.fold(
      (l) => emit(GetPromotedProductsError(l)),
      (r) => emit(GetPromotedProductsSuccess(r)),
    );
  }
}
