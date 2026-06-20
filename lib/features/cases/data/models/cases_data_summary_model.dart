class CasesDataSummaryModel {
  final String id;
  final String charityId;
  final String title;
  final String description;
  final String? imageUrl;
  final int targetAmount;
  final int collectedAmount;
  final int status;
  final DateTime publishedAt;
  final String? createdBy;

  CasesDataSummaryModel({
    required this.id,
    required this.charityId,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.targetAmount,
    required this.collectedAmount,
    required this.status,
    required this.publishedAt,
    this.createdBy,
  });

  factory CasesDataSummaryModel.fromJson(Map<String, dynamic> json) {
    return CasesDataSummaryModel(
      id: json['id'],
      charityId: json['charityId'],
      title: json['title'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      targetAmount: json['targetAmount'],
      collectedAmount: json['collectedAmount'],
      status: json['status'],
      publishedAt: DateTime.parse(json['publishedAt'] as String),
      createdBy: json['createdBy'],
    );
  }
}
