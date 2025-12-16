import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/data_source/merchant_auth_somte_data_source.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/models/get_all_shippinh_model/get_all_shipping_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class MerchantAuthRepo {
  final MerchantAuthSomteDataSource remoteDataSource;

  MerchantAuthRepo({required this.remoteDataSource});

  Future<Either<ApiErrorModel, dynamic>> registerMerchant(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await remoteDataSource.registerMerchant(data: data);
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<GetAllShippingCompainesResponseModel>>>
  getAllShippingcompaines(
    {
      required String countryCode,
    }
  ) async {
    try {
      final response = await remoteDataSource.getAllShippingcompaines(
        countryCode: countryCode,
      );
      return Right(
        (response.data as List)
            .map((e) => GetAllShippingCompainesResponseModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> setupMerchantBasicInfo({
    required Map<String, dynamic> data,
    required String merchantId,
  }) async {
    try {
      final response = await remoteDataSource.setupMerchantBasicInfo(
        data: data,
        merchantId: merchantId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> setupMerchantSocialMedia({
    required Map<String, dynamic> data,
    required String merchantId,
  }) async {
    try {
      final response = await remoteDataSource.setupMerchantSocialMedia(
        data: data,
        merchantId: merchantId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> setupMerchantBankingInfo({
    required Map<String, dynamic> data,
    required String merchantId,
  }) async {
    try {
      final response = await remoteDataSource.setupMerchantBankingInfo(
        data: data,
        merchantId: merchantId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> setupMerchantImages({
    required FormData data,
    required String merchantId,
  }) async {
    try {
      final response = await remoteDataSource.setupMerchantImages(
        data: data,
        merchantId: merchantId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
