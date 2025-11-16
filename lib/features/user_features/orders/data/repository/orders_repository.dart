import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/orders/data/data_source/orders_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/order_response_model.dart';
import 'package:dartz/dartz.dart';

class OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<OrdersResponseModel>>> getAllOrders({
    required String token,
  }) async {
    try {
      final response = await remoteDataSource.getAllOrders(token: token);
      final List<OrdersResponseModel> orders = (response.data["data"] as List)
          .map((order) => OrdersResponseModel.fromJson(order))
          .toList();
      return Right(orders);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

   
}
