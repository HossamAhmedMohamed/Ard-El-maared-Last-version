import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/data_source/login_and_register_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/models/login_models/login_model.dart';
import 'package:dartz/dartz.dart';

class LoginAndRegisterRepo {
  final LoginAndRegisterRemoteDataSource remoteDataSource;
  LoginAndRegisterRepo({required this.remoteDataSource});

  Future<Either<ApiErrorModel, dynamic>> register(
    final String username,
    final String email,
    final String phone,
    final String password,
    final String confirmPassword,
  ) async {
    try {
      final response = await remoteDataSource.register(
        username: username,
        email: email,
        phone: phone,
        password: password,
        confirmPassword: confirmPassword,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }


  Future<Either<ApiErrorModel, LoginResponseModel>> login(
    final String email,
    final String password,
  ) async {
    try {
      final response = await remoteDataSource.login(
        email: email,
        password: password,
      );
      return Right(LoginResponseModel.fromJson(response.data));
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, LoginResponseModel>> signInWithGoogle(
    final String idToken,
  ) async {
    try {
      final response = await remoteDataSource.signInWithGoogle(
        idToken: idToken,
      );
      return Right(LoginResponseModel.fromJson(response.data));
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
