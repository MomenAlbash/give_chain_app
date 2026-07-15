import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/charities/data/models/charities_list_response_model.dart';
import 'package:give_chain_app/features/charities/data/repo/charities_repo.dart';
import 'package:meta/meta.dart';

part 'get_charities_data_state.dart';

class GetCharitiesDataCubit extends Cubit<GetCharitiesDataState> {
  GetCharitiesDataCubit(this._charitiesRepo) : super(GetCharitiesDataInitial());
  final CharitiesRepo _charitiesRepo;

  Future<void> fetchCharitesData() async {
    emit(GetCharitiesDataLoading());
    final result = await _charitiesRepo.getCharities();

    result.fold(
      (failure) {
        emit(GetCharitiesDataFailure(failure.errorMessage));
      },
      (charitiesListResponseModel) {
        emit(GetCharitiesDataSuccess(charitiesListResponseModel));
      },
    );
  }
}
