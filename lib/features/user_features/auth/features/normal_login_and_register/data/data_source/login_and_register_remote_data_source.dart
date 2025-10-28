// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class LoginAndRegisterRemoteDataSource {
  final ApiConsumer apiConsumer;
  LoginAndRegisterRemoteDataSource({required this.apiConsumer});

  Future<Response> register(
  {  required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,}
  ) async{
    return await apiConsumer.post(
      EndPoints.register,
      data: {
        'username': username,
        'email': email,
        'phone': phone,
        'password': password,
        'confirmPassword': confirmPassword,
      }
    );
  }


  Future<Response> login(
      {required String email,
      required String password,}
      ) async{
    return await apiConsumer.post(
        EndPoints.login,
        data: {
          'email': email,
          'password': password,
        }
    );
  }

  Future<Response> signInWithGoogle(
      {required String idToken,}
      ) async{
    return await apiConsumer.post(
        EndPoints.googleSignIn,
        data: {
          'idToken': idToken,
        }
    );
  }
}
