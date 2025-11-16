import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:dartz/dartz.dart';

class CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, dynamic>> addToCart({
    required String token,
    required String productId,
    required int quantity,
    List<String?>? variationsId,
  }) async {
    try {
      final response = await remoteDataSource.addToCart(
        token: token,
        productId: productId,
        quantity: quantity,
        variationsId: variationsId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> removeFromCart({
    required String token,
    required String productId,
  }) async {
    try {
      final response = await remoteDataSource.removeFromCart(
        token: token,
        productId: productId,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, List<CartResponseModel>>> getCartItems({
    required String token,
  }) async {
    try {
      final response = await remoteDataSource.getCartItems(token: token);
      final List<CartResponseModel> cartItems = (response.data["items"] as List)
          .map((item) => CartResponseModel.fromJson(item))
          .toList();
      return Right(cartItems);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> getCartItemsTotalAndCount({
    required String token,
  }) async {
    try {
      final response = await remoteDataSource.getCartItemsTotalAndCount(
        token: token,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> updateCartQuantity({
    required String token,
    required String productId,
    required int quantity,
  }) async {
    try {
      final response = await remoteDataSource.updateCartQuantity(
        token: token,
        productId: productId,
        quantity: quantity,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> createOrder({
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
    try {
      final response = await remoteDataSource.createOrder(
        token: token,
        fullName: fullName,
        phoneNumber: phoneNumber,
        email: email,
        addressLine1: addressLine1,
        addressLine2: addressLine2,
        city: city,
        state: state,
        country: country,
        postalCode: postalCode,
        items: items,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
