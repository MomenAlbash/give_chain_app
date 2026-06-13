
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
  });

  factory CharitiesDataSummaryModel.fromJson(Map<String, dynamic> json) {
    return CharitiesDataSummaryModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      subDomain: json['subDomain'],
      logoUrl: json['logoUrl'],
      country: json['country'],
      city: json['city'],
      status: json['status'],
      date: DateTime.parse(json['date']),
    );
  }

}