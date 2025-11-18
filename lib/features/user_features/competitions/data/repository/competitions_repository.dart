import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:dartz/dartz.dart';

class CompetitionsRepository {
  final CompetitionsRemoteDataSource remoteDataSource;

  CompetitionsRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<CompetitionsResponseModel>>>
  getCompetitions({required String token}) async {
    try {
      final response = await remoteDataSource.getAllCompetitions(token: token);
      final List<CompetitionsResponseModel> competitions =
          (response.data as List)
              .map(
                (competition) =>
                    CompetitionsResponseModel.fromJson(competition),
              )
              .toList();
      return Right(competitions);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }

  Future<Either<ApiErrorModel, CompetitionsResponseModel>>
  getSingleCompetition({required String token, required String id}) async {
    try {
      final response = await remoteDataSource.getSingleCompetition(
        id: id,
        token: token,
      );

      return Right(CompetitionsResponseModel.fromJson(response.data));
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
