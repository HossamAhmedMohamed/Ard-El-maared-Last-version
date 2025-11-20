import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisements_model/ads_model.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/repository/advertisements_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_advertisements_state.dart';

class GetAdvertisementsCubit extends Cubit<GetAdvertisementsState> {
  GetAdvertisementsCubit(this.advertisementsRepository)
    : super(GetAdvertisementsInitial());

  final AdvertisementsRepository advertisementsRepository;

  int currentPage = 1;
  final int limit = 10;

  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<AdvertisementsModel> allAds = [];

  Future<void> getAds({bool isLoadMore = false}) async {
    final token = await sl<SecureCacheHelper>().getData(key: "accessToken");

    if (!hasMore && isLoadMore) return;
    if (isLoading) return;
    if (isClosed) return;

    if (!isLoadMore) {
      // Initial Load
      currentPage = 1;
      allAds.clear();
      hasMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      isLoadingMore = false;

      emit(GetAdvertisementsLoading());
    } else {
      // Load More
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;

      emit(GetAdvertisementsSuccess(advertisementsModelList: allAds));
    }

    final response = await advertisementsRepository.getAllAds(
      token: token ?? "",
      page: currentPage,
      limit: limit,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        isLoading = false;

        if (isLoadMore) {
          isLoadingMore = false;
          hasLoadMoreError = true;

          emit(GetAdvertisementsSuccess(advertisementsModelList: allAds));
        } else {
          emit(GetAdvertisementsError(error: error));
        }
      },
      (ads) {
        if (ads.isEmpty) {
          hasMore = false;
        } else {
          allAds.addAll(ads);
          currentPage++;
        }

        isLoading = false;
        isLoadingMore = false;
        hasLoadMoreError = false;

        emit(GetAdvertisementsSuccess(advertisementsModelList: allAds));
      },
    );
  }
}
