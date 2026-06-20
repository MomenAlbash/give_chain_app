import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/login/data/models/login_response_model.dart';
import 'package:meta/meta.dart';
import 'package:give_chain_app/features/login/data/models/login_request_model.dart';
import 'package:give_chain_app/features/login/data/repo/login_repo.dart';

part 'login_cubit_state.dart';

class LoginCubit extends Cubit<LoginCubitState> {
  final LoginRepo _loginRepo;

  LoginCubit(this._loginRepo) : super(LoginCubitInitial());

  Future<void> userLogin({required LoginRequestModel loginRequestBody}) async {
    emit(LoginCubitLoading());

    final result = await _loginRepo.login(loginRequestBody);

    result.fold(
      (failure) {
        emit(LoginCubitFailure(failure.errorMessage));
      },
      (loginResponse) {
        emit(LoginCubitSuccess(loginResponse));
      },
    );
  }

  changeVisiblePassword() {
    isVisible = !isVisible;
    emit(UserPasswordIsVisibleState());
  }

  bool isVisible = false;
}
