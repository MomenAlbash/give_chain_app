import 'package:give_chain_app/features/home/data/models/home_data_model.dart';

class HomeResponseModel {
  final String? message;
  final HomeDataModel? data;
  final List<String> errors;
  final bool isSuccess;

  HomeResponseModel({
    this.message,
    this.data,
    this.errors = const [],
    this.isSuccess = false,
  });

  factory HomeResponseModel.fromJson(Map<String, dynamic> json) {
    final dataJson = json['data'];

    return HomeResponseModel(
      message: json['message']?.toString(),
      data: dataJson is Map
          ? HomeDataModel.fromJson(Map<String, dynamic>.from(dataJson))
          : null,
      errors: json['errors'] is List
          ? json['errors']
                .whereType<dynamic>()
                .map((item) => item?.toString() ?? '')
                .where((item) => item.isNotEmpty)
                .toList()
          : const <String>[],
      isSuccess: json['isSuccess'] == true,
    );
  }
}
