import 'package:give_chain_app/features/campaigns/data/models/creator_model.dart';
import 'package:give_chain_app/features/cases/data/models/case_category_model.dart';

class CasesDataSummaryModel {
  final String id;
  final String charityId;
  final String? categoryId;
  final CaseCategoryModel? category;
  final int priority;
  final String? cityId;
  final String? locationDetails;
  final String title;
  final String description;
  final int status;
  final DateTime publishedAt;
  final DateTime? closedAt;
  final String? closedNotes;
  final String? createdBy;
  final String? createdByUserName;
  final CreatorModel? creator;
  final List<CaseMediaModel> medias;
  final String? imageUrl;

  CasesDataSummaryModel({
    required this.id,
    required this.charityId,
    this.categoryId,
    this.category,
    this.priority = 0,
    this.cityId,
    this.locationDetails,
    required this.title,
    required this.description,
    required this.status,
    required this.publishedAt,
    this.closedAt,
    this.closedNotes,
    this.createdBy,
    this.createdByUserName,
    this.creator,
    this.medias = const [],
    this.imageUrl,
  });

  factory CasesDataSummaryModel.fromJson(Map<String, dynamic> json) {
    final mediasJson = json['medias'];
    final medias = mediasJson is List
        ? mediasJson.map((item) => CaseMediaModel.fromJson(item)).toList()
        : <CaseMediaModel>[];

    return CasesDataSummaryModel(
      id: json['id']?.toString() ?? '',
      charityId: json['charityId']?.toString() ?? '',
      categoryId: json['categoryId']?.toString(),
      category: json['category'] != null && json['category'] is Map
          ? CaseCategoryModel.fromJson(
              Map<String, dynamic>.from(json['category']),
            )
          : null,
      priority: json['priority'] is num ? json['priority'].toInt() : 0,
      cityId: json['cityId']?.toString(),
      locationDetails: json['locationDetails']?.toString(),
      title:
          json['title']?.toString() ?? json['campaignName']?.toString() ?? '',
      description:
          json['description']?.toString() ??
          json['campaignDescription']?.toString() ??
          '',
      status: json['status'] is num ? json['status'].toInt() : 0,
      publishedAt: json['publishedAt'] != null && json['publishedAt'] != ''
          ? DateTime.parse(json['publishedAt'].toString())
          : DateTime.now(),
      closedAt: json['closedAt'] != null && json['closedAt'] != ''
          ? DateTime.parse(json['closedAt'].toString())
          : null,
      closedNotes: json['closedNotes']?.toString(),
      createdBy: json['createdBy']?.toString(),
      createdByUserName: json['createdByUserName']?.toString(),
      creator: json['creator'] != null && json['creator'] is Map
          ? CreatorModel.fromJson(
              Map<String, dynamic>.from(json['creator']),
            )
          : null,
      medias: medias,
      imageUrl: medias.isNotEmpty ? medias.first.url : null,
    );
  }
}

class CaseMediaModel {
  final String id;
  final int ownerType;
  final String ownerId;
  final String url;
  final int mediaType;
  final bool isPrimary;
  final DateTime uploadedAt;

  CaseMediaModel({
    required this.id,
    required this.ownerType,
    required this.ownerId,
    required this.url,
    required this.mediaType,
    required this.isPrimary,
    required this.uploadedAt,
  });

  factory CaseMediaModel.fromJson(Map<String, dynamic> json) {
    return CaseMediaModel(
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
