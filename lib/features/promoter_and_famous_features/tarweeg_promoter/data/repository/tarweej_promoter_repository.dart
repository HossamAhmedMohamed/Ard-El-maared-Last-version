import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/data_source/tarweeg_promoter_remote_data_source.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/models/tarweej_promoter_earning_products.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:dartz/dartz.dart';

class TarweejPromoterRepository {
  final TarweegPromoterRemoteDataSource remoteDataSource;
  TarweejPromoterRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, TarweejPromoterEarningModel>>
  getTarweegPromotersReportsEarning({required String token}) async {
    try {
      final response = await remoteDataSource.getTarweegPromotersReportsEarning(
        token: token,
      );
      return Right(TarweejPromoterEarningModel.fromJson(response.data));
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<ProductResponseModel>>>
  getPromotedproducts({required String token}) async {
    try {
      final response = await remoteDataSource.getPromotedProducts(token: token);
      final List<ProductResponseModel> products = (response.data as List)
          .map((productJson) => ProductResponseModel.fromJson(productJson))
          .toList();
      return Right(products);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
