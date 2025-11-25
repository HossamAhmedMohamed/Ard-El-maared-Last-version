import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/data_source/merchant_auth_somte_data_source.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/models/get_all_shippinh_model/get_all_shipping_model.dart';
import 'package:dartz/dartz.dart';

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
  getAllShippingcompaines() async {
    try {
      final response = await remoteDataSource.getAllShippingcompaines();
      return Right(
        (response.data as List)
            .map((e) => GetAllShippingCompainesResponseModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> createStore({
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await remoteDataSource.createStore(data: data);
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
