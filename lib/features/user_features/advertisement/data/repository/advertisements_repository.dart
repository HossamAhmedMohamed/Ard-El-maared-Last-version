import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisements_model/ads_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AdvertisementsRepository {
  final AdvertisementsRemoteDataSource remoteDataSource;

  AdvertisementsRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<AdvertisementsModel>>> getAllAds({
    required String token,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remoteDataSource.getAllAds(
        token: token,
        page: page,
        limit: limit,
      );
      final List<AdvertisementsModel> ads =
          (response.data["announcements"] as List)
              .map((e) => AdvertisementsModel.fromJson(e))
              .toList();
      return Right(ads);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, dynamic>> addAd({
    required String token,
    required  FormData data,
  }) async {
    try {
      final response = await remoteDataSource.addAd(token: token, data: data);
      return Right(response.data);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
