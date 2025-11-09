import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class AuthPromoteRemoteDataSource {
  final ApiConsumer apiConsumer;
  AuthPromoteRemoteDataSource({required this.apiConsumer});

  Future<Response> registerPromoter({
    required final String fullName,
    required final String email,
    required final String phone,
    required final String password,
    required final String confirmPassword,
    required final String countryCode,
    required final String cityCode,
    required final String instagramHandle,
    required final String tiktokHandle,
    required final String facebookHandle,
  }) async {
    final response = await apiConsumer.post(
      EndPoints.registerPromoter,
      data: {
        "fullName": fullName,
        "email": email,
        "phone": phone,
        "password": password,
        "confirmPassword": confirmPassword,
        "countryCode": countryCode,
        "cityCode": cityCode,
        "instagramHandle": instagramHandle,
        "tiktokHandle": tiktokHandle,
        "facebookHandle": facebookHandle
      },
    );
    return response;
  }
}
