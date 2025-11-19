import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/repository/competitions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'competitions_state.dart';

class CompetitionsCubit extends Cubit<CompetitionsState> {
  CompetitionsCubit(this.competitionsRepository) : super(CompetitionsInitial());
  final CompetitionsRepository competitionsRepository;

  Future<void> getCompetitions() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(CompetitionsLoading());
    final response = await competitionsRepository.getCompetitions(
      token: token ?? "",
    );
    if (isClosed) return;
    response.fold(
      (error) => emit(CompetitionsError(error: error)),
      (competitions) =>
          emit(CompetitionsLoaded(competitionsList: competitions)),
    );
  }
}
