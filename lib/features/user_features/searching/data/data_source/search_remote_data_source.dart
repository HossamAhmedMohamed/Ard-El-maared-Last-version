import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class SearchRemoteDataSource {
  final ApiConsumer apiConsumer;

  SearchRemoteDataSource({required this.apiConsumer});

  Future<Response> searchProducts({
    required String token,
    required String query,
        required int page,
    required int limit,
  }) async {
    final response = await apiConsumer.get(
      "${EndPoints.homeProducts}/search",
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {
        "q": query,
        "page": page,
        "limit": limit
      }
    );
    return response;
  }

  Future<Response> searchRealEstates({
    required String token,
    required String query,
    required int page,
    required int limit,
  }) async {
    final response = await apiConsumer.get(
      "${EndPoints.realEstate}/search",
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {
        "q": query,
        "page": page,
        "limit": limit
      }
    );
    return response;
  }
}
