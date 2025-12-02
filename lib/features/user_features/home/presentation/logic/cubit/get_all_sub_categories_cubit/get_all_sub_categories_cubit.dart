import 'dart:convert';
import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/sub_categories_model/get_all_sub_categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_all_sub_categories_state.dart';

class GetAllSubCategoriesCubit extends Cubit<GetAllSubCategoriesState> {
  GetAllSubCategoriesCubit(this.homeRepository)
    : super(GetAllSubCategoriesInitial());
  final HomeRepository homeRepository;

  Future<void> getAllSubCategories() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(GetAllSubCategoriesLoading());
    final result = await homeRepository.getAllSubCategories(token: token ?? "");
    if (isClosed) return;
    result.fold((l) => emit(GetAllSubCategoriesError(l)), (r) async {
      await _saveSubCategoriesToCache(r);
      emit(GetAllSubCategoriesLoaded(r));
    });
  }

  Future<void> _saveSubCategoriesToCache(
    List<GetAllSubCategoriesModel> subCategories,
  ) async {
    try {
      final List<Map<String, dynamic>> subCategoriesJson = subCategories
          .map((category) => category.toJson())
          .toList();
      final String subCategoriesString = jsonEncode(subCategoriesJson);
      await sl<CacheHelper>().saveData(
        key: 'cachedSubCategories',
        value: subCategoriesString,
      );
    } catch (e) {
      if (kDebugMode) {
        log('Error saving sub categories to cache: $e');
      }
    }
  }
}
