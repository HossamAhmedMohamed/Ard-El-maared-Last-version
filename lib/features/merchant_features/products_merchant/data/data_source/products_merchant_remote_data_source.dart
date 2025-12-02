import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class ProductsMerchantRemoteDataSource {
  final ApiConsumer apiConsumer;
  ProductsMerchantRemoteDataSource({required this.apiConsumer});

  Future<Response> createMerchantProduct({
    required String token,
    required FormData productData,
  }) async {
    return await apiConsumer.post(
      EndPoints.merchantProducts,
      data: productData,
      headers: {'Authorization': 'Bearer $token'},
    );
  }

  Future<Response> getMerchantProducts({
    required String token,
    required int page,
    required int limit,
  }) async {
    return await apiConsumer.get(
      headers: {'Authorization': 'Bearer $token'},
      EndPoints.merchantProducts,
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  Future<Response> getSingleMerchantProduct({
    required String token,
    required String productId,
  }) async {
    return await apiConsumer.get(
      headers: {'Authorization': 'Bearer $token'},
      "${EndPoints.merchantProducts}/$productId",
    );
  }
}
