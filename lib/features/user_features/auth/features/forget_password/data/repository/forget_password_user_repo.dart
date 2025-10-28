import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/data_source/forget_password_user_remote_data_source.dart';
import 'package:dartz/dartz.dart';

class ForgetPasswordUserRepository {
  final ForgetPasswordUserRemoteDataSource remoteDataSource;
  ForgetPasswordUserRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, String>> sendForgetPasswordEmail({
    required String email,
  }) async {
    try {
      final response = await remoteDataSource.sendForgetPasswordEmail(
        email: email,
      );
      return Right(response.data['message']);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, String>> verifyCode({
    required String email,
    required String code,
  }) async {
    try {
      final response = await remoteDataSource.verifyCode(
        email: email,
        code: code,
      );
      return Right(response.data['message']);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, String>> resetPassword({
    required String email,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await remoteDataSource.resetPassword(
        email: email,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );
      return Right(response.data['message']);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
