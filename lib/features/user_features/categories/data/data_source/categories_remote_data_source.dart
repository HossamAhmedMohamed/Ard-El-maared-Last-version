import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class CategoriesRemoteDataSource {
  final ApiConsumer apiConsumer;

  CategoriesRemoteDataSource({required this.apiConsumer});

  Future<Response> getSubCategoriesByCategoryId({
    required String token,
    required String id,
  }) async {
    final response = await apiConsumer.get(
      "${EndPoints.subCategories}/$id",
      headers: {"Authorization": "Bearer $token"},
    );

    return response;
  }

  Future<Response> getProductByCategory({
    required String token,
    required String categoryId,
    String? subCategoryId,
    required int page,
    required int limit,
  }) async {
    final Map<String, dynamic> params = {
      "categoryId": categoryId,
      "page": page,
      "limit": limit,
    };
    if (subCategoryId != null) {
      params["subCategoryId"] = subCategoryId;
    }
    final response = await apiConsumer.get(
      EndPoints.homeProducts,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: params,
    );
    return response;
  }

  Future<Response> getAllRealEstates({
    required String token,
    required int page,
    required int limit,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.realEstate,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {"page": page, "limit": limit},
    );
    return response;
  }

  Future<Response> getSingleRealEstate({
    required String token,
    required String id,
  }) async {
    final response = await apiConsumer.get(
      "${EndPoints.realEstate}/$id",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }
}
