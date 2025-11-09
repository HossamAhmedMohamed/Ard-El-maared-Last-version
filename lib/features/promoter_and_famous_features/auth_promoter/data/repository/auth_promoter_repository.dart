import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/data_source/auth_promote_remote_data_source.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/models/promoter_register_response_model/promoter_register_response_model.dart';
import 'package:dartz/dartz.dart';

class AuthPromoterRepository {
  final AuthPromoteRemoteDataSource remoteDataSource;

  AuthPromoterRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, PromoteRegisterResponse>> registerPromoter({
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
    try {
      final response = await remoteDataSource.registerPromoter(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
        confirmPassword: confirmPassword,
        countryCode: countryCode,
        cityCode: cityCode,
        instagramHandle: instagramHandle,
        tiktokHandle: tiktokHandle,
        facebookHandle: facebookHandle,
      );
      return Right(PromoteRegisterResponse.fromJson(response.data));
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
