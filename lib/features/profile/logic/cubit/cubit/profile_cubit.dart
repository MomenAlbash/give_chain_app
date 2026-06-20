import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/profile/data/models/profile_response_model.dart';
import 'package:give_chain_app/features/profile/data/repo/profile_repo.dart';
import 'package:meta/meta.dart';

part 'profile_cubit_state.dart';

class ProfileCubit extends Cubit<ProfileCubitState> {
  final ProfileRepo _profileRepo;

  ProfileCubit(this._profileRepo) : super(ProfileCubitInitial());

  Future<void> fetchProfile() async {
    emit(ProfileCubitLoading());

    final result = await _profileRepo.getProfile();

    result.fold(
      (failure) {
        emit(ProfileCubitFailure(failure.errorMessage));
      },
      (profileResponse) {
        emit(ProfileCubitSuccess(profileResponse));
      },
    );
  }
}
