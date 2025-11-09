import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class CartRemoteDataSource {
  final ApiConsumer apiConsumer;
  CartRemoteDataSource({required this.apiConsumer});

  Future<Response> addToCart({
    required String token,
    required String productId,
    required int quantity,
    List<String?>? variationsId,
  }) async {
    final response = await apiConsumer.post(
      EndPoints.addToCart,
      headers: {"Authorization": "Bearer $token"},
      data: {
        "productId": productId,
        "quantity": quantity,
        "variationIds": variationsId,
      },
    );
    return response;
  }

  Future<Response> removeFromCart({
    required String token,
    required String productId,
  }) async {
    final response = await apiConsumer.delete(
      "${EndPoints.removeFromCart}/$productId",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> getCartItems({required String token}) async {
    final response = await apiConsumer.get(
      EndPoints.getCartItems,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> getCartItemsTotalAndCount({required String token}) async {
    final response = await apiConsumer.get(
      "${EndPoints.getCartItems}/total",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> updateCartQuantity({
    required String token,
    required String productId,
    required int quantity,
  }) async {
    final response = await apiConsumer.patch(
      "${EndPoints.getCartItems}/$productId",
      headers: {"Authorization": "Bearer $token"},
      data: {"quantity": quantity},
    );
    return response;
  }
}
