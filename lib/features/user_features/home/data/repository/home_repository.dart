import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/data_source/home_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:dartz/dartz.dart';

class HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  HomeRepository({required this.remoteDataSource});

  Future<Either<ApiErrorModel, List<CategoryHomeModel>>> getAllCategories({
    required String token,
  }) async {
    try {
      final response = await remoteDataSource.getAllCategories(token: token);

      final List<CategoryHomeModel> categories = (response.data as List)
          .map((categoryJson) => CategoryHomeModel.fromJson(categoryJson))
          .toList();
      return Right(categories);
    } catch (e) {
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
