import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';

class CampaignResponseModel {
  final String? message;
  final CampaignDataSummaryModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CampaignResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CampaignResponseModel.fromJson(Map<String, dynamic> json) {
    return CampaignResponseModel(
      message: json['message'],
      data: json['data'] != null
          ? CampaignDataSummaryModel.fromJson(
              Map<String, dynamic>.from(json['data']),
            )
          : null,
      errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      isSuccess: json['isSuccess'] ?? false,
    );
  }
}
