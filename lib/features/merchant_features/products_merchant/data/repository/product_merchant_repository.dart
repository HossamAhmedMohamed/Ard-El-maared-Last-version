import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/data_source/products_merchant_remote_data_source.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_products_model/merchant_products_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ProductMerchantRepository {
  final ProductsMerchantRemoteDataSource remoteDataSource;
  ProductMerchantRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, dynamic>> createMerchantProduct({
    required String token,
    required FormData productData,
  }) async {
    try {
      final response = await remoteDataSource.createMerchantProduct(
        productData: productData,
        token: token,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<MerchantProductsModel>>>
  getMerchantProducts({
    required String token,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remoteDataSource.getMerchantProducts(
        token: token,
        page: page,
        limit: limit,
      );
      final List<MerchantProductsModel> products =
          (response.data['data'] as List).map((productJson) {
            return MerchantProductsModel.fromJson(productJson);
          }).toList();
      return Right(products);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, MerchantSingleProductModel>>
  getSingleMerchantProduct({
    required String token,
    required String productId,
  }) async {
    try {
      final response = await remoteDataSource.getSingleMerchantProduct(
        token: token,
        productId: productId,
      );
      return Right(MerchantSingleProductModel.fromJson(response.data));
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> updateMerchantProduct({
    required String token,
    required String productId,
    required FormData productData,
  }) async {
    try {
      final response = await remoteDataSource.updateMerchantProduct(
        token: token,
        productId: productId,
        productData: productData,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> deleteMerchantProduct({
    required String token,
    required String productId,
  }) async {
    try {
      final response = await remoteDataSource.deleteMerchantProduct(
        token: token,
        productId: productId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
