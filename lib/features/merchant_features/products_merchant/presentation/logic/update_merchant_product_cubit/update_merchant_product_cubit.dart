import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'update_merchant_product_state.dart';

class UpdateMerchantProductCubit extends Cubit<UpdateMerchantProductState> {
  UpdateMerchantProductCubit(this.productMerchantRepository)
    : super(UpdateMerchantProductInitial());
  final ProductMerchantRepository productMerchantRepository;
  Future<void> updateMerchantProduct({
    required String productId,
    required FormData updatedData,
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if(isClosed) return;
    emit(UpdateMerchantProductLoading());
    final result = await productMerchantRepository.updateMerchantProduct(
      token: token ?? "",
      productId: productId,
      productData: updatedData,
    );
    if(isClosed) return;
    result.fold(
      (error) => emit(UpdateMerchantProductFailure(error: error)),
      (data) => emit(UpdateMerchantProductSuccess(data: data)),
    );
  }
}
