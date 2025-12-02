import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_products_model/merchant_products_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_merchant_products_state.dart';

class GetMerchantProductsCubit extends Cubit<GetMerchantProductsState> {
  GetMerchantProductsCubit(this.productMerchantRepository)
    : super(GetMerchantProductsInitial());

  final ProductMerchantRepository productMerchantRepository;

  int currentPage = 1;
  final int limit = 6;

  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<MerchantProductsModel> allProducts = [];

  Future<void> getMerchantProducts({bool isLoadMore = false}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');

    if (!hasMore && isLoadMore) return;
    if (isLoading) return;
    if (isClosed) return;

    if (!isLoadMore) {
      currentPage = 1;
      allProducts.clear();
      hasMore = true;
      isLoadingMore = false;
      hasLoadMoreError = false;
      isLoading = true;
      emit(GetMerchantProductsLoading());
    } else {
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      emit(GetMerchantProductsSuccess(allProducts));
    }

    final result = await productMerchantRepository.getMerchantProducts(
      token: token ?? "",
      page: currentPage,
      limit: limit,
    );

    if (isClosed) return;

    result.fold(
      (error) {
        isLoading = false;

        if (isLoadMore) {
          isLoadingMore = false;
          hasLoadMoreError = true;
          emit(GetMerchantProductsSuccess(allProducts));
        } else {
          emit(GetMerchantProductsError(error));
        }
      },
      (products) {
        if (products.isEmpty) {
          hasMore = false;
        } else {
          allProducts.addAll(products);
          currentPage++;
        }

        isLoading = false;
        isLoadingMore = false;
        hasLoadMoreError = false;

        emit(GetMerchantProductsSuccess(allProducts));
      },
    );
  }
}
