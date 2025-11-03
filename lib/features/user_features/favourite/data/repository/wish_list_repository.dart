import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/data_source/wish_list_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/models/wishlist_response_model.dart';
import 'package:dartz/dartz.dart';

class WishListRepository {
  final WishListRemoteDataSource remoteDataSource;

  WishListRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<WishListResponseModel>>> getWishList({
    required String token,
    required String type,
  }) async {
    try {
      final response = await remoteDataSource.getWishListItems(
        token: token,
        type: type,
      );
      final wishListItems = (response.data as List)
          .map((item) => WishListResponseModel.fromJson(item))
          .toList();
      return Right(wishListItems);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> removeFromWishList({
    required String token,
    required String id,
    required String type,
  }) async {
    try {
      final response = await remoteDataSource.removeFromWishList(
        token: token,
        id: id,
        type: type,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
