part of 'get_charities_data_cubit.dart';

@immutable
sealed class GetCharitiesDataState {}

final class GetCharitiesDataInitial extends GetCharitiesDataState {}

final class GetCharitiesDataLoading extends GetCharitiesDataState {}

final class GetCharitiesDataSuccess extends GetCharitiesDataState {
  final CharitiesListResponseModel charitiesListResponseModel;

  GetCharitiesDataSuccess(this.charitiesListResponseModel);
}

final class GetCharitiesDataFailure extends GetCharitiesDataState {
  final String errorMessage;
  GetCharitiesDataFailure(this.errorMessage);  
}
