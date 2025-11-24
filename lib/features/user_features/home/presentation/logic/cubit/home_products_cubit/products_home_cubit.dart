import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'products_home_state.dart';

class ProductsHomeCubit extends Cubit<ProductsHomeState> {
  ProductsHomeCubit(this.homeRepository) : super(ProductsHomeInitial());
  final HomeRepository homeRepository;

  int currentPage = 1;
  final int limit = 6;
  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<ProductResponseModel> allProducts = [];
  Future<void> getProducts({bool isLoadMore = false}) async {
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
      emit(ProductsHomeLoading());
    } else {
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      emit(ProductsHomeSuccess(productsList: allProducts));
    }
    final result = await homeRepository.getProducts(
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
          emit(ProductsHomeSuccess(productsList: allProducts));
        } else {
          isLoadingMore = false;
          hasLoadMoreError = false;
          emit(ProductsHomeError(error: error));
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
        emit(ProductsHomeSuccess(productsList: allProducts));
      },
    );
  }
}
