import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class TarweegPromoterRemoteDataSource {
  final ApiConsumer apiConsumer;

  TarweegPromoterRemoteDataSource({required this.apiConsumer});

  Future<Response> getTarweegPromotersReportsEarning({
    required String token,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.getPromotersReportsEarining,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> getPromotedProducts({
    required String token,
  }) async{
    final response = await apiConsumer.get(
      EndPoints.getPromotedProducts,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }
}
