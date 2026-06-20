import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/cases/data/models/cases_list_response_model.dart';
import 'package:give_chain_app/features/cases/data/repo/cases_repo.dart';
import 'package:meta/meta.dart';

part 'get_cases_data_state.dart';

class GetCasesDataCubit extends Cubit<GetCasesDataState> {
  GetCasesDataCubit(this._casesRepo) : super(GetCasesDataInitial());
  final CasesRepo _casesRepo;
  Future<void> fetchCasesData() async {
    emit(GetCasesDataLoading());
    final result = await _casesRepo.getCases();
    result.fold(
      (failure) {
        emit(GetCasesDataFailure(failure.errorMessage));
      },
      (casesListResponseModel) {
        emit(GetCasesDataSuccess(casesListResponseModel));
      },
    );
  }
}
