import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';

class CasesListItemDataModel {
  final List<CasesDataSummaryModel> items;
  final int totalCount;
  final int page;
  final int pageSize;
  final int totalPages;

  CasesListItemDataModel({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
    required this.totalPages,
  });

  factory CasesListItemDataModel.fromJson(Map<String, dynamic> json) {
    return CasesListItemDataModel(
      items: (json['items'] as List)
          .map((item) => CasesDataSummaryModel.fromJson(item))
          .toList(),
      totalCount: json['totalCount'],
      page: json['page'],
      pageSize: json['pageSize'],
      totalPages: json['totalPages'],
    );
  }
}
