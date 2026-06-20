import 'package:give_chain_app/features/campaigns/data/models/campaign_list_item_data_model.dart';

class CampaignListResponseModel {
  final String? message;
  final CampaignListItemDataModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CampaignListResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CampaignListResponseModel.fromJson(Map<String, dynamic> json) {
    return CampaignListResponseModel(
      message: json['message'],
      data: json['data'] != null
          ? CampaignListItemDataModel.fromJson(json['data'])
          : null,
      errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      isSuccess: json['isSuccess'],
    );
  }
}
