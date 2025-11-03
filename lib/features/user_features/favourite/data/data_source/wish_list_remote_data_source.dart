import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class WishListRemoteDataSource {
  final ApiConsumer apiConsumer;

  WishListRemoteDataSource({required this.apiConsumer});

  Future<Response> getWishListItems({
    required String token,
    required String type,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.wishList,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {"type": type},
    );
    return response;
  }

  Future<Response> removeFromWishList({
    required String token,
    required String id,
    required String type,
  }) async {
    final response = await apiConsumer.delete(
      "${EndPoints.removeFromWishList}$type/$id",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }
}
