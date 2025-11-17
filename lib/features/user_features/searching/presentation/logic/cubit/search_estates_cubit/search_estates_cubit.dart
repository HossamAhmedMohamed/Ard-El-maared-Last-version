import 'dart:async';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/real_estates_model/get_all_real_estates_model.dart';
import 'package:ardualmuearid/features/user_features/searching/data/repository/search_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'search_estates_state.dart';

class SearchEstatesCubit extends Cubit<SearchEstatesState> {
  SearchEstatesCubit(this.searchRepository) : super(SearchEstatesInitial());

  final SearchRepository searchRepository;

  int currentPage = 1;
  final int limit = 10;
  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<RealEstateResponseModel> allEstates = [];

  Timer? _debounce;

  Future<void> searchRealEstates({
    required String query,
    bool isLoadMore = false,
  }) async {
    if (isClosed) return;
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    // Debounce
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      if (query.isEmpty) {
        allEstates.clear();
        emit(SearchEstatesInitial());
        return;
      }

      if (!hasMore && isLoadMore) return;
      if (isLoading) return;

      if (!isLoadMore) {
        currentPage = 1;
        allEstates.clear();
        hasMore = true;
        hasLoadMoreError = false;
        isLoading = true;
        emit(SearchEstatesLoading());
      } else {
        isLoadingMore = true;
        hasLoadMoreError = false;
        emit(SearchEstatesLoaded(estates: allEstates));
      }

      final response = await searchRepository.searchRealEstates(
        token: token ?? "",
        query: query,
        page: currentPage,
        limit: limit,
      );

      if (isClosed) return;

      response.fold(
        (error) {
          isLoading = false;
          isLoadingMore = false;

          if (isLoadMore) {
            hasLoadMoreError = true;
            emit(SearchEstatesLoaded(estates: allEstates));
          } else {
            emit(SearchEstatesError(error: error));
          }
        },
        (list) {
          isLoading = false;
          isLoadingMore = false;

          if (list.isEmpty) {
            hasMore = false;
          } else {
            allEstates.addAll(list);
            currentPage++;
          }

          emit(SearchEstatesLoaded(estates: allEstates));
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
