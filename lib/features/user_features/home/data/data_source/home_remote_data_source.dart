import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class HomeRemoteDataSource {
  final ApiConsumer apiConsumer;
  HomeRemoteDataSource({required this.apiConsumer});

  Future<Response> getProducts({
    required String token,
    required int page,
    required int limit,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.homeProducts,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {"page": page, "limit": limit},
    );
    return response;
  }

  Future<Response> getProductById({
    required String token,
    required String id,
  }) async {
    final response = await apiConsumer.get(
      "${EndPoints.homeProducts}/$id",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> getAllCategories({required String token}) async {
    final response = await apiConsumer.get(
      EndPoints.homeCategories,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> getAllBrands({required String token , required int page , required int limit}) async {
    final response = await apiConsumer.get(
      EndPoints.homeBrands,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {
        "page": page,
        "limit": limit
      }
    );
    return response;
  }

  Future<Response> addToWishList({
    required String token,
    required String productId,
    required String type,
  }) async {
    final response = await apiConsumer.post(
      EndPoints.addToWishList,
      headers: {"Authorization": "Bearer $token"},
      data: {"type": type, "productId": productId},
    );
    return response;
  }

  Future<Response> removeFromWishList({
    required String token,
    required String productId,
    required String type,
  }) async {
    final response = await apiConsumer.delete(
      "${EndPoints.removeFromWishList}$type/$productId",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }



  Future<Response> checkIsInWishList({
    required String token,
    required String productId,
    required String type,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.checkWishList,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {
        "type": type,
        "id": productId
      }
    );
    return response;
  }

  Future<Response> getAllSubCategories({
    required String token,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.homeSubCategories,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;

  }
}
