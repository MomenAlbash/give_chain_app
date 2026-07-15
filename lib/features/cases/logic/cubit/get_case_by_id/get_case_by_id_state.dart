part of 'get_case_by_id_cubit.dart';

@immutable
sealed class GetCaseByIdState {}

final class GetCaseByIdInitial extends GetCaseByIdState {}

final class GetCaseByIdLoading extends GetCaseByIdState {}

final class GetCaseByIdSuccess extends GetCaseByIdState {
  final CaseResponseModel caseResponseModel;

  GetCaseByIdSuccess(this.caseResponseModel);
}

final class GetCaseByIdFailure extends GetCaseByIdState {
  final String errorMessage;

  GetCaseByIdFailure(this.errorMessage);
}
