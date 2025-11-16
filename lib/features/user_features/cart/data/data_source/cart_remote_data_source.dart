import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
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

  Future<Response> createOrder({
    required String token,
    required String fullName,
    required String phoneNumber,
    required String email,
    required String addressLine1,
    required String addressLine2,
    required String city,
    required String state,
    required String country,
    required String postalCode,
    required List<CartResponseModel> items,
  }) async {
    List<Map<String, dynamic>> itemsJson = items
        .map((item) => {"productId": item.productId, "quantity": item.quantity})
        .toList();
    final response = await apiConsumer.post(
      EndPoints.orders,
      data: {
        "shippingAddress": {
          "fullName": fullName,
          "phone": phoneNumber,
          "email": email,
          "addressLine1": addressLine1,
          "addressLine2": addressLine2,
          "city": city,
          "state": state,
          "country": country,
          "postalCode": postalCode,
        },

        "items": itemsJson,
      },
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }
}
