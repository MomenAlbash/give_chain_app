import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/home/data/models/home_response_model.dart';
import 'package:give_chain_app/features/home/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'home_cubit_state.dart';

class HomeCubit extends Cubit<HomeCubitState> {
  final HomeRepo _homeRepo;

  HomeCubit(this._homeRepo) : super(HomeCubitInitial());

  Future<void> fetchHomeData() async {
    emit(HomeCubitLoading());

    final result = await _homeRepo.getHome();

    result.fold(
      (failure) => emit(HomeCubitFailure(failure.errorMessage)),
      (homeResponse) => emit(HomeCubitSuccess(homeResponse)),
    );
  }
}
