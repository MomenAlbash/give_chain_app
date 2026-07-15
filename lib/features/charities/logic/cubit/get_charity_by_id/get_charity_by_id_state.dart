part of 'get_charity_by_id_cubit.dart';

@immutable
sealed class GetCharityByIdState {}

final class GetCharityByIdInitial extends GetCharityByIdState {}

final class GetCharityByIdLoading extends GetCharityByIdState {}

final class GetCharityByIdSuccess extends GetCharityByIdState {
  final CharityResponseModel charityResponseModel;

  GetCharityByIdSuccess(this.charityResponseModel);
}

final class GetCharityByIdFailure extends GetCharityByIdState {
  final String errorMessage;

  GetCharityByIdFailure(this.errorMessage);
}
