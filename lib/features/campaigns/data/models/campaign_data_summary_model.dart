
class CampaignDataSummaryModel {
  final String id;
  final String charityId;
  final int ownerType;
  final bool isTrusted;
  final String campaignName;
  final String campaignDescription;
  final DateTime startDate;
  final DateTime? endDate;
  final int status;
  final String? createdBy;
  final String? createdByUserName;
  final CampaignCreatorModel? creator;
  final String? campaignTypeId;
  final CampaignTypeModel? campaignType;
  final dynamic goalType;
  final double targetAmount;
  final double collectedAmount;
  final double? targetQuantity;
  final double? achievedQuantity;
  final String? goalUnit;
  final List<CampaignMediaModel> medias;
  final String? imageUrl;

  CampaignDataSummaryModel({
    required this.id,
    required this.charityId,
    required this.ownerType,
    required this.isTrusted,
    required this.campaignName,
    required this.campaignDescription,
    required this.startDate,
    this.endDate,
    required this.status,
    this.createdBy,
    this.createdByUserName,
    this.creator,
    this.campaignTypeId,
    this.campaignType,
    this.goalType,
    this.targetAmount = 0.0,
    this.collectedAmount = 0.0,
    this.targetQuantity,
    this.achievedQuantity,
    this.goalUnit,
    this.medias = const [],
    this.imageUrl,
  });

  factory CampaignDataSummaryModel.fromJson(Map<String, dynamic> json) {
    final mediasJson = json['medias'];
    final mediaList = mediasJson is List
        ? mediasJson.map((item) => CampaignMediaModel.fromJson(item)).toList()
        : <CampaignMediaModel>[];

    final targetAmountValue = json['targetAmount'];
    final achievedAmountValue = json['achievedAmount'];

    return CampaignDataSummaryModel(
      id: json['id']?.toString() ?? '',
      charityId: json['charityId']?.toString() ?? '',
      ownerType: json['ownerType'] is num ? json['ownerType'].toInt() : 0,
      isTrusted: json['isTrusted'] == true,
      campaignName: json['campaignName']?.toString() ?? '',
      campaignDescription: json['campaignDescription']?.toString() ?? '',
      startDate: json['startDate'] != null && json['startDate'] != ''
          ? DateTime.parse(json['startDate'].toString())
          : DateTime.now(),
      endDate: json['endDate'] != null && json['endDate'] != ''
          ? DateTime.parse(json['endDate'].toString())
          : null,
      status: json['status'] is num ? json['status'].toInt() : 0,
      createdBy: json['createdBy']?.toString(),
      createdByUserName: json['createdByUserName']?.toString(),
      creator: json['creator'] != null && json['creator'] is Map
          ? CampaignCreatorModel.fromJson(
              Map<String, dynamic>.from(json['creator']),
            )
          : null,
      campaignTypeId: json['campaignTypeId']?.toString(),
      campaignType: json['campaignType'] != null
          ? CampaignTypeModel.fromJson(
              Map<String, dynamic>.from(json['campaignType']),
            )
          : null,
      goalType: json['goalType'],
      targetAmount: targetAmountValue is num
          ? targetAmountValue.toDouble()
          : 0.0,
      collectedAmount: achievedAmountValue is num
          ? achievedAmountValue.toDouble()
          : 0.0,
      targetQuantity: json['targetQuantity'] is num
          ? json['targetQuantity'].toDouble()
          : null,
      achievedQuantity: json['achievedQuantity'] is num
          ? json['achievedQuantity'].toDouble()
          : null,
      goalUnit: json['goalUnit']?.toString(),
      medias: mediaList,
      imageUrl: mediaList.isNotEmpty ? mediaList.first.url : null,
    );
  }
}

class CampaignCreatorModel {
  final String id;
  final String? userName;
  final String? email;
  final bool isCharityUser;

  CampaignCreatorModel({
    required this.id,
    this.userName,
    this.email,
    this.isCharityUser = false,
  });

  factory CampaignCreatorModel.fromJson(Map<String, dynamic> json) {
    return CampaignCreatorModel(
      id: json['id']?.toString() ?? '',
      userName: json['userName']?.toString(),
      email: json['email']?.toString(),
      isCharityUser: json['isCharityUser'] == true,
    );
  }
}

class CampaignTypeModel {
  final String id;
  final String? name;
  final String? description;
  final String? iconUrl;
  final String? charityCategoryId;

  CampaignTypeModel({
    required this.id,
    this.name,
    this.description,
    this.iconUrl,
    this.charityCategoryId,
  });

  factory CampaignTypeModel.fromJson(Map<String, dynamic> json) {
    return CampaignTypeModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString(),
      description: json['description']?.toString(),
      iconUrl: json['iconUrl']?.toString(),
      charityCategoryId: json['charityCategoryId']?.toString(),
    );
  }
}

class CampaignMediaModel {
  final String id;
  final int ownerType;
  final String ownerId;
  final String url;
  final int mediaType;
  final bool isPrimary;
  final DateTime uploadedAt;

  CampaignMediaModel({
    required this.id,
    required this.ownerType,
    required this.ownerId,
    required this.url,
    required this.mediaType,
    required this.isPrimary,
    required this.uploadedAt,
  });

  factory CampaignMediaModel.fromJson(Map<String, dynamic> json) {
    return CampaignMediaModel(
      id: json['id']?.toString() ?? '',
      ownerType: json['ownerType'] is num ? json['ownerType'].toInt() : 0,
      ownerId: json['ownerId']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      mediaType: json['mediaType'] is num ? json['mediaType'].toInt() : 0,
      isPrimary: json['isPrimary'] == true,
      uploadedAt: json['uploadedAt'] != null && json['uploadedAt'] != ''
          ? DateTime.parse(json['uploadedAt'].toString())
          : DateTime.now(),
    );
  }
}
