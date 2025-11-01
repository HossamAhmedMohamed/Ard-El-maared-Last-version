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

  Future<Response> getAllBrands({required String token}) async {
    final response = await apiConsumer.get(
      EndPoints.homeBrands,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }
}
