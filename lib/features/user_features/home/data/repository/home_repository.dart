import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/data_source/home_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/brands_home/brands_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/sub_categories_model/get_all_sub_categories_model.dart';
import 'package:dartz/dartz.dart';

class HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  HomeRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<ProductResponseModel>>> getProducts({
    required String token,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remoteDataSource.getProducts(
        token: token,
        page: page,
        limit: limit,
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

  Future<Either<ApiErrorModel, ProductResponseModel>> getProductById({
    required String token,
    required String id,
  }) async {
    try {
      final response = await remoteDataSource.getProductById(
        token: token,
        id: id,
      );
      return Right(ProductResponseModel.fromJson(response.data));
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<CategoryHomeModel>>> getAllCategories({
    required String token,
  }) async {
    try {
      final response = await remoteDataSource.getAllCategories(token: token);

      final List<CategoryHomeModel> categories = (response.data as List)
          .map((categoryJson) => CategoryHomeModel.fromJson(categoryJson))
          .toList();
      return Right(categories);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<BrandResponseModel>>> getAllBrands({
    required String token,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remoteDataSource.getAllBrands(
        token: token,
        page: page,
        limit: limit,
      );

      final List<BrandResponseModel> brands = (response.data["data"] as List)
          .map((brand) => BrandResponseModel.fromJson(brand))
          .toList();
      return Right(brands);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> addToWishList({
    required String token,
    required String productId,
    required String type,
  }) async {
    try {
      final response = await remoteDataSource.addToWishList(
        token: token,
        productId: productId,
        type: type,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> removeFromWishList({
    required String token,
    required String productId,
    required String type,
  }) async {
    try {
      final response = await remoteDataSource.removeFromWishList(
        token: token,
        productId: productId,
        type: type,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, bool>> checkIsInWishList({
    required String token,
    required String productId,
    required String type,
  }) async {
    try {
      final response = await remoteDataSource.checkIsInWishList(
        token: token,
        productId: productId,
        type: type,
      );
      return Right(response.data["isInWishlist"]);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<GetAllSubCategoriesModel>>>
  getAllSubCategories({required String token}) async {
    try {
      final response = await remoteDataSource.getAllSubCategories(token: token);

      final List<GetAllSubCategoriesModel> subCategories =
          (response.data as List)
              .map(
                (subCategoryJson) =>
                    GetAllSubCategoriesModel.fromJson(subCategoryJson),
              )
              .toList();
      return Right(subCategories);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
