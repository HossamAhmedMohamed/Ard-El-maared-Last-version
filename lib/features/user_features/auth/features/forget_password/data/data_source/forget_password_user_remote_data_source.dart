import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class ForgetPasswordUserRemoteDataSource {
  final ApiConsumer apiConsumer;
  ForgetPasswordUserRemoteDataSource({required this.apiConsumer});


  Future<Response> sendForgetPasswordEmail({
    required String email,
  }) async {
    return await apiConsumer.post(
       EndPoints.forgetPassword,
      data: {
        'email': email,
      },
    );
  }

  Future<Response> verifyCode({
    required String email,
    required String code,
  }) async {
    return await apiConsumer.post(
      EndPoints.verifyCode,
      data: {
        'email': email,
        'resetCode': code,
      },
    );
  }


  Future<Response> resetPassword({
    required String email,
    required String newPassword,
    required String confirmPassword,
  }) async {
    return await apiConsumer.post(
      EndPoints.resetPassword,
      data: {
        'email': email,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      },
    );
  }
}