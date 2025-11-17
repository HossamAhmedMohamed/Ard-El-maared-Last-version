import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class ProfileRemoteDataSource {
  final ApiConsumer apiConsumer;

  ProfileRemoteDataSource({required this.apiConsumer});

  Future<Response> getProfile({required String token}) async {
    final response = await apiConsumer.get(
      EndPoints.myProfile,
      headers: {"Authorization": "Bearer $token"},
    );
    return response;
  }

  Future<Response> updateProfile({
    required String token,
     required Map<String, dynamic> data,
  }) async {
    final response = await apiConsumer.patch(
      EndPoints.myProfile,
      headers: {"Authorization": "Bearer $token"},
      data:  data,
    );
    return response;
  }

  Future<Response> uploadProfilePhoto({
    required String token,
    required FormData data,
  }) async {
    final response = await apiConsumer.post(
      EndPoints.uploadProfilePicture,
      headers: {"Authorization": "Bearer $token"},
      data: data,
    );
    return response;
  }
}
