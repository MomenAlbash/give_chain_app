part of 'sign_up_cubit_cubit.dart';

@immutable
sealed class SignUpCubitState {}

class SignUpCubitInitial extends SignUpCubitState {}

class SignUpCubitFailure extends SignUpCubitState {
  final String errorMessage;
  SignUpCubitFailure(this.errorMessage);
}
class SignUpCubitLoading extends SignUpCubitState {}

class SignUpCubitSuccess extends SignUpCubitState {
  final String message;
  SignUpCubitSuccess(this.message);
}
