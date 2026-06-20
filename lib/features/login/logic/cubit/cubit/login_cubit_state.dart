part of 'login_cubit_cubit.dart';

@immutable
sealed class LoginCubitState {}


 class LoginCubitInitial extends LoginCubitState {}
 class LoginCubitFailure extends LoginCubitState {
  final String errorMessage;
  LoginCubitFailure(this.errorMessage);
}
 class LoginCubitLoading extends LoginCubitState {}
 class LoginCubitSuccess extends LoginCubitState {
  LoginResponseModel loginResponse;
  LoginCubitSuccess(this.loginResponse);   
}
class UserPasswordIsVisibleState extends LoginCubitState{}