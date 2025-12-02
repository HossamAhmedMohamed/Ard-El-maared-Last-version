import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'create_merchant_product_state.dart';

class CreateMerchantProductCubit extends Cubit<CreateMerchantProductState> {
  CreateMerchantProductCubit(this.productMerchantRepository)
    : super(CreateMerchantProductInitial());
  final ProductMerchantRepository productMerchantRepository;

  Future<void> createMerchantProduct({required FormData productData}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(CreateMerchantProductLoading());
    final result = await productMerchantRepository.createMerchantProduct(
      productData: productData,
      token: token ?? "",
    );
    if (isClosed) return;
    result.fold(
      (error) {
        emit(CreateMerchantProductFailure(error: error));
      },
      (response) {
        emit(CreateMerchantProductSuccess(response: response));
      },
    );
  }
}
