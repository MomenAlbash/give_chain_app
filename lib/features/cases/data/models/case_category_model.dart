class CaseCategoryModel {
  final String id;
  final String? name;
  final String? iconUrl;
  final String? charityCategoryId;

  CaseCategoryModel({
    required this.id,
    this.name,
    this.iconUrl,
    this.charityCategoryId,
  });

  factory CaseCategoryModel.fromJson(Map<String, dynamic> json) {
    return CaseCategoryModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString(),
      iconUrl: json['iconUrl']?.toString(),
      charityCategoryId: json['charityCategoryId']?.toString(),
    );
  }
}
