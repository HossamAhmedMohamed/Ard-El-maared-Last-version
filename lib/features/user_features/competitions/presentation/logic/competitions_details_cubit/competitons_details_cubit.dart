import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/repository/competitions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'competitons_details_state.dart';

class CompetitonsDetailsCubit extends Cubit<CompetitonsDetailsState> {
  CompetitonsDetailsCubit(this.competitionsRepository)
    : super(CompetitonsDetailsInitial());
  final CompetitionsRepository competitionsRepository;

  Future<void> getSingleCompetition({required String id}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(CompetitonsDetailsLoading());
    final response = await competitionsRepository.getSingleCompetition(
      token: token ?? "",
      id: id,
    );
    if (isClosed) return;
    response.fold(
      (error) => emit(CompetitonsDetailsError(error: error)),
      (competitions) =>
          emit(CompetitonsDetailsLoaded(competitions: competitions)),
    );
  }
}
