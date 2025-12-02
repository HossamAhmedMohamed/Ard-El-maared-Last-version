import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'merchant_single_product_state.dart';

class MerchantSingleProductCubit extends Cubit<MerchantSingleProductState> {
  MerchantSingleProductCubit(this.productMerchantRepository)
    : super(MerchantSingleProductInitial());
  final ProductMerchantRepository productMerchantRepository;

  Future<void> fetchSingleMerchantProduct({required String productId}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(MerchantSingleProductLoading());
    final result = await productMerchantRepository.getSingleMerchantProduct(
      token: token ?? "",
      productId: productId,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(MerchantSingleProductError(error: error)),
      (product) => emit(MerchantSingleProductLoaded(product: product)),
    );
  }
}
