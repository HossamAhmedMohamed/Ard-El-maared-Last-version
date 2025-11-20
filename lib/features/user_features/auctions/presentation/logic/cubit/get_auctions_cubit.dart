import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/models/get_auction_model.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/repository/auctions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_auctions_state.dart';

class GetAuctionsCubit extends Cubit<GetAuctionsState> {
  GetAuctionsCubit(this.auctionsRepository) : super(GetAuctionsInitial());

  final AuctionsRepository auctionsRepository;

  int currentPage = 1;
  final int limit = 10;

  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<GetAuctionModel> allAuctions = [];

  Future<void> getAuctions({bool isLoadMore = false}) async {
    final token = await sl<SecureCacheHelper>().getData(key: "accessToken");

    // Block multiple calls
    if (!hasMore && isLoadMore) return;
    if (isLoading) return;
    if (isClosed) return;

    if (!isLoadMore) {
      // Initial Load
      currentPage = 1;
      allAuctions.clear();
      hasMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      isLoadingMore = false;

      emit(GetAuctionsLoading());
    } else {
      // Load More
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;

      emit(GetAuctionsSuccess(auctions: allAuctions));
    }

    final response = await auctionsRepository.getAllAuctions(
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

          emit(GetAuctionsSuccess(auctions: allAuctions));
        } else {
          emit(GetAuctionsError(error: error));
        }
      },
      (data) {
        if (data.isEmpty) {
          hasMore = false;
        } else {
          allAuctions.addAll(data);
          currentPage++;
        }

        isLoading = false;
        isLoadingMore = false;
        hasLoadMoreError = false;

        emit(GetAuctionsSuccess(auctions: allAuctions));
      },
    );
  }
}
