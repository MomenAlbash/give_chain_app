part of 'get_campaign_by_id_cubit.dart';

@immutable
sealed class GetCampaignByIdState {}

final class GetCampaignByIdInitial extends GetCampaignByIdState {}

final class GetCampaignByIdLoading extends GetCampaignByIdState {}

final class GetCampaignByIdSuccess extends GetCampaignByIdState {
  final CampaignResponseModel campaignResponseModel;

  GetCampaignByIdSuccess(this.campaignResponseModel);
}

final class GetCampaignByIdFailure extends GetCampaignByIdState {
  final String errorMessage;

  GetCampaignByIdFailure(this.errorMessage);
}
