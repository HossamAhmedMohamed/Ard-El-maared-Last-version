import 'dart:async';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/features/user_features/search_products/data/repository/search_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'search_products_state.dart';

class SearchProductsCubit extends Cubit<SearchProductsState> {
  SearchProductsCubit(this.searchRepository) : super(SearchProductsInitial());
  final SearchRepository searchRepository;

  int currentPage = 1;
  final int limit = 5;
  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<ProductResponseModel> allProducts = [];

  Timer? _debounce;

  Future<void> searchProducts({
    required String query,
    bool isLoadMore = false,
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;

 
    if (_debounce?.isActive ?? false) _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (query.isEmpty) {
        allProducts.clear();
        emit(SearchProductsInitial());
        return;
      }

      if (!hasMore && isLoadMore) return;
      if (isLoading) return;
      if (isClosed) return;

      if (!isLoadMore) {
        currentPage = 1;
        allProducts.clear();
        hasMore = true;
        hasLoadMoreError = false;
        isLoading = true;
        emit(SearchProductsLoading());
      } else {
        isLoadingMore = true;
        hasLoadMoreError = false;
        isLoading = true;
        emit(SearchProductsLoaded(allProducts));
      }

      final result = await searchRepository.searchProducts(
        token: token ?? "",
        query: query,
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
            emit(SearchProductsLoaded(allProducts));
          } else {
            isLoadingMore = false;
            hasLoadMoreError = false;
            emit(SearchProductsError(error));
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
          emit(SearchProductsLoaded(allProducts));
        },
      );
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
