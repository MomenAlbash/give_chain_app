import 'package:give_chain_app/features/cases/data/models/cases_list_response_model.dart';

import 'package:give_chain_app/features/cases/data/models/cases_list_response_model.dart';



sealed class GetCasesDataState {}

final class GetCasesDataInitial extends GetCasesDataState {}

final class GetCasesDataLoading extends GetCasesDataState {}

final class GetCasesDataFailure extends GetCasesDataState {
  final String errorMessage;
  GetCasesDataFailure(this.errorMessage);
}

final class GetCasesDataSuccess extends GetCasesDataState {
  final CasesListResponseModel casesListResponseModel;
  GetCasesDataSuccess(this.casesListResponseModel);
}
