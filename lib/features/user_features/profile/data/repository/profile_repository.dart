import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/profile/data/models/profile_response_model/profile_response_model.dart';
import 'package:ardualmuearid/features/user_features/profile/data/remote_data_source/remote_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, ProfileResponseModel>> getMyProfile({
    required String token,
  }) async {
    try {
      final response = await remoteDataSource.getProfile(token: token);
      final ProfileResponseModel profile = ProfileResponseModel.fromJson(
        response.data,
      );
      return Right(profile);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> updateProfile({
    required String token,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await remoteDataSource.updateProfile(
        token: token,
        data: data,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> uploadProfilePhoto({
    required String token,
    required FormData data,
  }) async {
    try {
      final response = await remoteDataSource.uploadProfilePhoto(
        token: token,
        data: data,
      );
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
