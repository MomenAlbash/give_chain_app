import 'package:give_chain_app/features/cases/data/models/cases_list_item_data_model.dart';

class CasesListResponseModel {
  final String? message;
  final CasesListItemDataModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CasesListResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CasesListResponseModel.fromJson(Map<String, dynamic> json) {
    return CasesListResponseModel(
      message: json['message'],
      data: json['data'] != null
          ? CasesListItemDataModel.fromJson(json['data'])
          : null,
      errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      isSuccess: json['isSuccess'],
    );
  }
}
