import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/charities/data/models/charity_response_model.dart';
import 'package:give_chain_app/features/charities/data/repo/charities_repo.dart';
import 'package:meta/meta.dart';

part 'get_charity_by_id_state.dart';

class GetCharityByIdCubit extends Cubit<GetCharityByIdState> {
  GetCharityByIdCubit(this._charitiesRepo) : super(GetCharityByIdInitial());

  final CharitiesRepo _charitiesRepo;

  Future<void> fetchCharityById(String id) async {
    emit(GetCharityByIdLoading());
    final result = await _charitiesRepo.getCharityById(id: id);
    result.fold(
      (failure) => emit(GetCharityByIdFailure(failure.errorMessage)),
      (charityResponse) => emit(GetCharityByIdSuccess(charityResponse)),
    );
  }
}
