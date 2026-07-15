import 'package:bloc/bloc.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_response_model.dart';
import 'package:give_chain_app/features/campaigns/data/repo/campaign_repo.dart';
import 'package:meta/meta.dart';

part 'get_campaign_by_id_state.dart';

class GetCampaignByIdCubit extends Cubit<GetCampaignByIdState> {
  GetCampaignByIdCubit(this._campaignRepo) : super(GetCampaignByIdInitial());

  final CampaignRepo _campaignRepo;

  Future<void> fetchCampaignById(String id) async {
    emit(GetCampaignByIdLoading());
    final result = await _campaignRepo.getCampaignById(id: id);
    result.fold(
      (failure) => emit(GetCampaignByIdFailure(failure.errorMessage)),
      (campaignResponse) => emit(GetCampaignByIdSuccess(campaignResponse)),
    );
  }
}
