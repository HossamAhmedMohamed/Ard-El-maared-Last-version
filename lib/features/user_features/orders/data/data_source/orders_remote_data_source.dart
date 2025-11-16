import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class OrdersRemoteDataSource {
  final ApiConsumer apiConsumer;

  OrdersRemoteDataSource({required this.apiConsumer});

  Future<Response> getAllOrders({required String token}) async {
    final response = await apiConsumer.get(
      EndPoints.orders,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

 
}
