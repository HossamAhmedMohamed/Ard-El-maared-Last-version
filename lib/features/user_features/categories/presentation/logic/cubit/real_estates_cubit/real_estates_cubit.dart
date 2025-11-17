import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/real_estates_model/get_all_real_estates_model.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'real_estates_state.dart';

class RealEstatesCubit extends Cubit<RealEstatesState> {
  RealEstatesCubit(this.categoriesRepository) : super(RealEstatesInitial());
  final CategoriesRepository categoriesRepository;

  int currentPage = 1;
  final int limit = 5;

  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<RealEstateResponseModel> allRealEstates = [];

  Future<void> getAllRealEstates({bool isLoadMore = false}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');

    if (!hasMore && isLoadMore) return;
    if (isLoading) return;
    if (isClosed) return;

    if (!isLoadMore) {
      // First fetch
      currentPage = 1;
      allRealEstates.clear();
      hasMore = true;
      isLoadingMore = false;
      hasLoadMoreError = false;
      isLoading = true;
      emit(RealEstatesLoading());
    } else {
      // Load More
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      emit(RealEstatesLoaded(realEstatesList: allRealEstates));
    }

    final result = await categoriesRepository.getAllRealEstates(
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
          emit(RealEstatesLoaded(realEstatesList: allRealEstates));
        } else {
          isLoadingMore = false;
          hasLoadMoreError = false;
          emit(RealEstatesError(error: error));
        }
      },
      (realEstates) {
        if (realEstates.isEmpty) {
          hasMore = false;
        } else {
          allRealEstates.addAll(realEstates);
          currentPage++;
        }

        isLoading = false;
        isLoadingMore = false;
        hasLoadMoreError = false;

        emit(RealEstatesLoaded(realEstatesList: allRealEstates));
      },
    );
  }
}
