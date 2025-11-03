import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class CartRemoteDataSource {
  final ApiConsumer apiConsumer;
  CartRemoteDataSource({required this.apiConsumer});



  Future<Response> addToCart({
    required String token,
    required String productId,
  }) async {
    final response = await apiConsumer.post(
      EndPoints.addToCart,
      headers: {"Authorization": "Bearer $token"},
      data: {"productId": productId},
    );
    return response;
  }
}