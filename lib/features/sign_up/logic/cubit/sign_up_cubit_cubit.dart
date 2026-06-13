import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/sign_up/data/models/sign_up_request_model.dart';
import 'package:give_chain_app/features/sign_up/data/repo/sign_up_repo.dart';
import 'package:meta/meta.dart';

part 'sign_up_cubit_state.dart';

class SignUpCubitCubit extends Cubit<SignUpCubitState> {
  SignUpCubitCubit(this._signUpRepo) : super(SignUpCubitInitial());
  final SignUpRepo _signUpRepo;

  Future<void> userSignUp({
    required SignUpRequestBody signUpRequestBody,
  }) async {
    emit(SignUpCubitLoading());

    final result = await _signUpRepo.signUp(signUpRequestBody);

    result.fold(
      (failure) => emit(SignUpCubitFailure(failure.errorMessage)),
      (signUpResponse) => emit(SignUpCubitSuccess(signUpResponse.message!)),
    );
  }
}
