
import 'package:give_chain_app/features/charities/data/models/charities_data_summary_model.dart';

class CharitiesSummaryResponseModel   {
  final String? message;
  final CharitiesDataSummaryModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CharitiesSummaryResponseModel   ({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CharitiesSummaryResponseModel.fromJson(Map<String, dynamic> json) {
    return CharitiesSummaryResponseModel   (
      message: json['message'],
      data: json['data'] != null
          ? CharitiesDataSummaryModel.fromJson(json['data'])
          : null,
      errors: json['errors'] != null
          ? List<String>.from(json['errors'])
          : null,
      isSuccess: json['isSuccess'],
    );
  }
}
