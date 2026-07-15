part of 'home_cubit_cubit.dart';

@immutable
sealed class HomeCubitState {}

class HomeCubitInitial extends HomeCubitState {}

class HomeCubitLoading extends HomeCubitState {}

class HomeCubitFailure extends HomeCubitState {
  final String errorMessage;

  HomeCubitFailure(this.errorMessage);
}

class HomeCubitSuccess extends HomeCubitState {
  final HomeResponseModel homeResponse;

  HomeCubitSuccess(this.homeResponse);
}
