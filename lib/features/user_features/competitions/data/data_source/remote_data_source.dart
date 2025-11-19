import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class CompetitionsRemoteDataSource {
  final ApiConsumer apiConsumer;

  CompetitionsRemoteDataSource({required this.apiConsumer});

  Future<Response> getAllCompetitions({required String token}) async {
    final response = await apiConsumer.get(
      EndPoints.contests,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> getSingleCompetition({
    required String token,
    required String id,
  }) async {
    final response = await apiConsumer.get(
      "${EndPoints.contests}/$id",
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }
}
