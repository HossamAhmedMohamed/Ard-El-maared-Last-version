import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class AdvertisementsRemoteDataSource {
  final ApiConsumer apiConsumer;

  AdvertisementsRemoteDataSource({required this.apiConsumer});

  Future<Response> getAllAds({
    required String token,
    required int page,
    required int limit,
  }) async {
    final response = await apiConsumer.get(
      EndPoints.ads,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {"page": page, "limit": limit},
    );
    return response;
  }

  Future<Response> addAd({required String token , required  FormData data}) async {
    final response = await apiConsumer.post(
      EndPoints.ads,
      headers: {"Authorization": "Bearer $token"},
      data: data
    );
    return response;
  }
}
