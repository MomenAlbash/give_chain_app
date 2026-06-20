import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';

class CampaignListItemDataModel {
  final List<CampaignDataSummaryModel> items;
  final double totalCount;
  final double page;
  final double pageSize;
  final double totalPages;

  CampaignListItemDataModel({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
    required this.totalPages,
  });

  factory CampaignListItemDataModel.fromJson(Map<String, dynamic> json) {
    return CampaignListItemDataModel(
      items: (json['items'] as List)
          .map((item) => CampaignDataSummaryModel.fromJson(item))
          .toList(),
      totalCount: (json['totalCount'] as num).toDouble(), // تم التصحيح هنا
      page: (json['page'] as num).toDouble(), // تم التصحيح هنا
      pageSize: (json['pageSize'] as num).toDouble(), // تم التصحيح هنا
      totalPages: (json['totalPages'] as num).toDouble(), // تم التصحيح هنا
    );
  }
}