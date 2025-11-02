import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'products_by_category_state.dart';

class ProductsByCategoryCubit extends Cubit<ProductsByCategoryState> {
  ProductsByCategoryCubit(this.categoriesRepository)
      : super(ProductsByCategoryInitial());

  final CategoriesRepository categoriesRepository;

  int currentPage = 1;
  final int limit = 5;
  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<ProductResponseModel> allProducts = [];

  Future<void> getProductsByCategoriesId({
    required String categoryId,
    String? subCategoryId,
    bool isLoadMore = false,
  }) async {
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
      emit(ProductsByCategoryLoading());
    } else {
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      emit(ProductsByCategoryLoaded(productsList: allProducts));
    }

    final response = await categoriesRepository.getProductsByCategoriesId(
      token: token!,
      page: currentPage,
      limit: limit,
      categoryId: categoryId,
      subCategoryId: subCategoryId,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        isLoading = false;

        if (isLoadMore) {
          isLoadingMore = false;
          hasLoadMoreError = true;
          emit(ProductsByCategoryLoaded(productsList: allProducts));
        } else {
          isLoadingMore = false;
          hasLoadMoreError = false;
          emit(ProductsByCategoryError(error: error));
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
        emit(ProductsByCategoryLoaded(productsList: allProducts));
      },
    );
  }
}
