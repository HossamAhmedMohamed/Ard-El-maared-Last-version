import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'delete_merchant_product_state.dart';

class DeleteMerchantProductCubit extends Cubit<DeleteMerchantProductState> {
  DeleteMerchantProductCubit(this.productMerchantRepository)
    : super(DeleteMerchantProductInitial());
  final ProductMerchantRepository productMerchantRepository;

  Future<void> deleteMerchantProduct({
    required String productId,
   
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(DeleteMerchantProductLoading());
    final result = await productMerchantRepository.deleteMerchantProduct(
      token: token ?? "",
      productId: productId,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(DeleteMerchantProductFailure(error: error)),
      (data) => emit(DeleteMerchantProductSuccess(data: data)),
    );
  }
}
