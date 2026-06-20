part of 'profile_cubit.dart';

@immutable
sealed class ProfileCubitState {}

class ProfileCubitInitial extends ProfileCubitState {}

class ProfileCubitLoading extends ProfileCubitState {}

class ProfileCubitFailure extends ProfileCubitState {
  final String errorMessage;

  ProfileCubitFailure(this.errorMessage);
}

class ProfileCubitSuccess extends ProfileCubitState {
  final ProfileResponseModel profileResponse;

  ProfileCubitSuccess(this.profileResponse);
}
