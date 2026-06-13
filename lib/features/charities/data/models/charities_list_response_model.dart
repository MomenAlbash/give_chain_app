import 'package:give_chain_app/features/charities/data/models/charities_list_item_data_model.dart';

class CharitiesListResponseModel {
  final String? message;
  final CharitiesListItemDataModel? data;
  final List<String>? errors;
  final bool isSuccess;

  CharitiesListResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory CharitiesListResponseModel.fromJson(Map<String, dynamic> json) {
    return CharitiesListResponseModel(
      message: json['message'],
      data: json['data'] != null
          ? CharitiesListItemDataModel.fromJson(json['data'])
          : null,
      errors: json['errors'] != null
          ? List<String>.from(json['errors'])
          : null,
      isSuccess: json['isSuccess'],
    );
  }
}
