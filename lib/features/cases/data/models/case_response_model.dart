import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';

class CaseResponseModel {
  final String? message;
  final CasesDataSummaryModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CaseResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CaseResponseModel.fromJson(Map<String, dynamic> json) {
    return CaseResponseModel(
      message: json['message'],
      data: json['data'] != null
          ? CasesDataSummaryModel.fromJson(Map<String, dynamic>.from(json['data']))
          : null,
      errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      isSuccess: json['isSuccess'] ?? false,
    );
  }
}
