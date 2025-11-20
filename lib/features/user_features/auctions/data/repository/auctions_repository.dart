import 'dart:developer';

import 'package:ardualmuearid/core/api/api_error_handler.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/models/get_auction_model.dart';
import 'package:dartz/dartz.dart';

class AuctionsRepository {
  final AuctionsRemotedataSource remotedataSource;

  AuctionsRepository({required this.remotedataSource});

  Future<Either<ApiErrorModel, List<GetAuctionModel>>> getAllAuctions({
    required String token,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await remotedataSource.getAllAuctions(token: token , page: page , limit: limit);
      final List<GetAuctionModel> auctions = (response.data["items"] as List)
          .map((e) => GetAuctionModel.fromJson(e))
          .toList();
      return Right(auctions);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
