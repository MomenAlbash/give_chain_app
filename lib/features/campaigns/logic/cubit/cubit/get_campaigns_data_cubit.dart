import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_list_response_model.dart';
import 'package:give_chain_app/features/campaigns/data/repo/campaign_repo.dart';
import 'package:meta/meta.dart';

part 'get_campaigns_data_state.dart';

class GetCampaignsDataCubit extends Cubit<GetCampaignsDataState> {
  GetCampaignsDataCubit(this._campaignRepo) : super(GetCampaignsDataInitial());
  final CampaignRepo _campaignRepo;

  Future<void> fetchCampaignsData() async {
    emit(GetCampaignsDataLoading());
    final result = await _campaignRepo.getCampaigns();
    result.fold(
      (failure) {
        emit(GetCampaignsDataFailure(failure.errorMessage));
      },
      (campaignListResponse) {
        emit(GetCampaignsDataSuccess(campaignListResponse));
      },
    );
  }
}
