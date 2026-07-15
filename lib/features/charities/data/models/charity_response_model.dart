import 'package:give_chain_app/features/charities/data/models/charities_data_summary_model.dart';

class CharityResponseModel {
  final String? message;
  final CharitiesDataSummaryModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CharityResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CharityResponseModel.fromJson(Map<String, dynamic> json) {
    return CharityResponseModel(
      message: json['message'],
      data: json['data'] != null
          ? CharitiesDataSummaryModel.fromJson(
              Map<String, dynamic>.from(json['data']),
            )
          : null,
      errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      isSuccess: json['isSuccess'] ?? false,
    );
  }
}
