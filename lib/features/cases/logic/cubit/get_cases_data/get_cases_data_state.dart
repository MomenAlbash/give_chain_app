part of 'get_cases_data_cubit.dart';

@immutable
sealed class GetCasesDataState {}

final class GetCasesDataInitial extends GetCasesDataState {}

final class GetCasesDataLoading extends GetCasesDataState {}

final class GetCasesDataSuccess extends GetCasesDataState {
  final CasesListResponseModel casesListResponseModel;

  GetCasesDataSuccess(this.casesListResponseModel);
}

final class GetCasesDataFailure extends GetCasesDataState {
  final String errorMessage;

  GetCasesDataFailure(this.errorMessage);
}
