import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';
import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';
import 'package:give_chain_app/features/charities/data/models/charities_data_summary_model.dart';

class HomeDataModel {
  final List<CampaignDataSummaryModel> featuredCampaigns;
  final List<CharitiesDataSummaryModel> recentCharities;
  final List<CasesDataSummaryModel> recentCases;

  HomeDataModel({
    this.featuredCampaigns = const [],
    this.recentCharities = const [],
    this.recentCases = const [],
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    return HomeDataModel(
      featuredCampaigns: (json['featuredCampaigns'] as List? ?? [])
          .map(
            (item) => CampaignDataSummaryModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
      recentCharities: (json['recentCharities'] as List? ?? [])
          .map(
            (item) => CharitiesDataSummaryModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
      recentCases: (json['recentCases'] as List? ?? [])
          .map(
            (item) => CasesDataSummaryModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
    );
  }
}
