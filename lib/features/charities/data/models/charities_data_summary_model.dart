import 'package:give_chain_app/features/charities/data/models/charity_category_model.dart';

class CharitiesDataSummaryModel {
  final String id;
  final String name;
  final String description;
  final String subDomain;
  final String logoUrl;
  final String country;
  final String city;
  final int status;
  final DateTime date;
  final List<CharityCategoryModel> categories;

  CharitiesDataSummaryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.subDomain,
    required this.logoUrl,
    required this.country,
    required this.city,
    required this.status,
    required this.date,
    this.categories = const [],
  });

  factory CharitiesDataSummaryModel.fromJson(Map<String, dynamic> json) {
    final categoriesJson = json['categories'];
    final categories = categoriesJson is List
        ? categoriesJson
              .whereType<Map<String, dynamic>>()
              .map(CharityCategoryModel.fromJson)
              .toList()
        : <CharityCategoryModel>[];

    return CharitiesDataSummaryModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      subDomain: json['subDomain']?.toString() ?? '',
      logoUrl: json['logoUrl']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      status: json['status'] is num ? json['status'].toInt() : 0,
      date: json['date'] != null && json['date'] != ''
          ? DateTime.parse(json['date'].toString())
          : DateTime.now(),
      categories: categories,
    );
  }
}
