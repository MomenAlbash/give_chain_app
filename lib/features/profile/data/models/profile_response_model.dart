import 'package:give_chain_app/features/profile/data/models/profile_data_model.dart';

class ProfileResponseModel {
  final String? message;
  final ProfileData? data;
  final List<String>? errors;
  final bool isSuccess;

  ProfileResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileResponseModel(
      message: json['message'] as String?,
      data: json['data'] != null
          ? ProfileData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isSuccess: json['isSuccess'] as bool,
    );
  }
}
