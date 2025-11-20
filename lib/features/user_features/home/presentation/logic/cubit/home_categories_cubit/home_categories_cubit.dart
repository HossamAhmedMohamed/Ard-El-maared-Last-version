import 'dart:convert';
import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_categories_state.dart';

class HomeCategoriesCubit extends Cubit<HomeCategoriesState> {
  HomeCategoriesCubit(this.homeRepository) : super(HomeCategoriesInitial());
  final HomeRepository homeRepository;

  Future<void> getCategories() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(HomeCategoriesLoading());
    final result = await homeRepository.getAllCategories(token: token ?? "");
    if (isClosed) return;
    result.fold((l) => emit(HomeCategoriesFailure(error: l)), (r) async{
      await _saveCategoriesToCache(r);
      emit(HomeCategoriesSuccess(categories: r));
    });
  }

  Future<void> _saveCategoriesToCache(
    List<CategoryHomeModel> categories,
  ) async {
    try {
      final List<Map<String, dynamic>> categoriesJson = categories
          .map((category) => category.toJson())
          .toList();
      final String categoriesString = jsonEncode(categoriesJson);
      await sl<CacheHelper>().saveData(
        key: 'cachedCategories',
        value: categoriesString,
      );
    } catch (e) {
      if (kDebugMode) {
        log('Error saving categories to cache: $e');
      }
    }
  }
}
