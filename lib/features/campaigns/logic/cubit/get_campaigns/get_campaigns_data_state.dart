part of 'get_campaigns_data_cubit.dart';

@immutable
sealed class GetCampaignsDataState {}

final class GetCampaignsDataInitial extends GetCampaignsDataState {}

final class GetCampaignsDataLoading extends GetCampaignsDataState {}

final class GetCampaignsDataSuccess extends GetCampaignsDataState {
  final CampaignListResponseModel campaignListResponseModel;

  GetCampaignsDataSuccess(this.campaignListResponseModel);
}

final class GetCampaignsDataFailure extends GetCampaignsDataState {
  final String errorMessage;

  GetCampaignsDataFailure(this.errorMessage);
}
