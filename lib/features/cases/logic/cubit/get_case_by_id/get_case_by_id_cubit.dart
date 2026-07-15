import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/cases/data/models/case_response_model.dart';
import 'package:give_chain_app/features/cases/data/repo/cases_repo.dart';
import 'package:meta/meta.dart';

part 'get_case_by_id_state.dart';

class GetCaseByIdCubit extends Cubit<GetCaseByIdState> {
  GetCaseByIdCubit(this._casesRepo) : super(GetCaseByIdInitial());

  final CasesRepo _casesRepo;

  Future<void> fetchCaseById(String id) async {
    emit(GetCaseByIdLoading());
    final result = await _casesRepo.getCaseById(id: id);
    result.fold(
      (failure) => emit(GetCaseByIdFailure(failure.errorMessage)),
      (caseResponse) => emit(GetCaseByIdSuccess(caseResponse)),
    );
  }
}
