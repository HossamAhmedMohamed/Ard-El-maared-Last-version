import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/real_estates_model/get_all_real_estates_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/features/user_features/searching/data/data_source/search_remote_data_source.dart';
import 'package:dartz/dartz.dart';

class SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<ProductResponseModel>>> searchProducts({
    required String token,
    required String query,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remoteDataSource.searchProducts(
        token: token,
        query: query,
        page: page,
        limit: limit,
      );
      final List<ProductResponseModel> products = (response.data as List)
          .map((productJson) => ProductResponseModel.fromJson(productJson))
          .toList();
      return Right(products);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<RealEstateResponseModel>>> searchRealEstates({
    required String token,
    required String query,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remoteDataSource.searchRealEstates(
        token: token,
        query: query,
        page: page,
        limit: limit,
      );
      final List<RealEstateResponseModel> products = (response.data as List)
          .map((productJson) => RealEstateResponseModel.fromJson(productJson))
          .toList();
      return Right(products);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
