class CharityCategoryModel {
  final String id;
  final String name;
  final String description;

  CharityCategoryModel({
    required this.id,
    required this.name,
    required this.description,
  });

  factory CharityCategoryModel.fromJson(Map<String, dynamic> json) {
    return CharityCategoryModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }
}
