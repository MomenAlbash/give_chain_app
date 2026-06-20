class CampaignDataSummaryModel {
  final String id;
  final String charityId;
  final String campaignName;
  final String campaignDescription;
  final double targetAmount;
  final double collectedAmount;
  final DateTime startDate;
  final DateTime? endDate;
  final double status;
  final String? imageUrl;
  final String? createdBy;

  CampaignDataSummaryModel({
    required this.id,
    required this.charityId,
    required this.campaignName,
    required this.campaignDescription,
    required this.targetAmount,
    required this.collectedAmount,
    required this.startDate,
    this.endDate,
    required this.status,
    this.imageUrl,
    this.createdBy,
  });

  factory CampaignDataSummaryModel.fromJson(Map<String, dynamic> json) {
    return CampaignDataSummaryModel(
      id: json['id'],
      charityId: json['charityId'],
      campaignName: json['campaignName'],
      campaignDescription: json['campaignDescription'],
      targetAmount: (json['targetAmount'] as num).toDouble(), // تم التصحيح هنا
      collectedAmount: (json['collectedAmount'] as num).toDouble(), // تم التصحيح هنا
      startDate: DateTime.parse(json['startDate']),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      status: (json['status'] as num).toDouble(), // تم التصحيح هنا
      imageUrl: json['imageUrl'],
      createdBy: json['createdBy'],
    );
  }
}