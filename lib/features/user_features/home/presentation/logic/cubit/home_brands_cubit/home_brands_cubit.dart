import 'dart:convert';
import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/brands_home/brands_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_brands_state.dart';

class HomeBrandsCubit extends Cubit<HomeBrandsState> {
  HomeBrandsCubit(this.homeRepository) : super(HomeBrandsInitial());
  final HomeRepository homeRepository;

  // Pagination Variables
  int currentPage = 1;
  final int limit = 10;
  bool hasMore = true;
  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasLoadMoreError = false;

  List<BrandResponseModel> allBrands = [];

  Future<void> fetchAllBrands({bool isLoadMore = false}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');

    if (!hasMore && isLoadMore) return;     
    if (isLoading) return;                 
    if (isClosed) return;

 
    if (!isLoadMore) {
      currentPage = 1;
      allBrands.clear();
      hasMore = true;
      isLoadingMore = false;
      hasLoadMoreError = false;
      isLoading = true;
      emit(HomeBrandsLoading());

    } else {
      // Load More
      isLoadingMore = true;
      hasLoadMoreError = false;
      isLoading = true;
      emit(HomeBrandsLoaded(brands: allBrands));
    }

    final result = await homeRepository.getAllBrands(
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
          emit(HomeBrandsLoaded(brands: allBrands));

        } else {
     
          emit(HomeBrandsError(error: error));
        }
      },
      (brandsList) async{
        await _saveBrandsToCache(brandsList);
        if (brandsList.isEmpty) {
          hasMore = false;
        } else {
          allBrands.addAll(brandsList);
          currentPage++;
        }

        isLoading = false;
        isLoadingMore = false;
        hasLoadMoreError = false;

        emit(HomeBrandsLoaded(brands: allBrands));
      },
    );
  }


    Future<void> _saveBrandsToCache(
    List<BrandResponseModel> brands,
  ) async {
    try {
      final List<Map<String, dynamic>> brandsJson = brands
          .map((brand) => brand.toJson())
          .toList();
      final String brandsString = jsonEncode(brandsJson);
      await sl<CacheHelper>().saveData(
        key: 'cachedBrands',
        value: brandsString,
      );
    } catch (e) {
      if (kDebugMode) {
        log('Error saving brands to cache: $e');
      }
    }
  }
}
