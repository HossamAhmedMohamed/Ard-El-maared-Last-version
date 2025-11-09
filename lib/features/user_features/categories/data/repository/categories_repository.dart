import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/categories/data/data_source/categories_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/sub_categories_model/sub_categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:dartz/dartz.dart';

class CategoriesRepository {
  final CategoriesRemoteDataSource remoteDataSource;
  CategoriesRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<SubCategoriesModel>>> getSubCategoriesByCategoryId({
    required String token,
    required String id,
  }) async {
    try {
      final response = await remoteDataSource.getSubCategoriesByCategoryId(
        token: token,
        id: id,
      );
      final List<SubCategoriesModel> subCategories = (response.data as List)
          .map((categoryJson) => SubCategoriesModel.fromJson(categoryJson))
          .toList();
      return Right(subCategories);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

Future<Either<ApiErrorModel, List<ProductResponseModel>>> getProductsByCategoriesId({
    required String token,
    required int page,
    required int limit,
    required String categoryId,
    String? subCategoryId,
  }) async {
    try {
      final response = await remoteDataSource.getProductByCategory(
        token: token,
        page: page,
        limit: limit,
        categoryId: categoryId,
        subCategoryId: subCategoryId,
      );
      final List<ProductResponseModel> products =
          (response.data["data"] as List)
              .map((productJson) => ProductResponseModel.fromJson(productJson))
              .toList();
      return Right(products);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }


}
