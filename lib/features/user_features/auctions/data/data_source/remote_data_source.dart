import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class AuctionsRemotedataSource {
  final ApiConsumer apiConsumer;
  AuctionsRemotedataSource({required this.apiConsumer});

  Future<Response> getAllAuctions({required String token , required int page , required int limit}) async {
    final response = await apiConsumer.get(
      EndPoints.auctions,
      headers: {"Authorization": "Bearer $token"},
      queryParameters: {"page": page, "limit": limit},
    );
    return response;
  }
}
