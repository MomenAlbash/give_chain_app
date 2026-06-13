/*

{
  "message": null,
  "data": {
    "userId": "94cf4d5a-97f6-4457-b334-82408007ebc6",
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI5NGNmNGQ1YS05N2Y2LTQ0NTctYjMzNC04MjQwODAwN2ViYzYiLCJlbWFpbCI6Im1vbWVuYmFzaDRAZ21haWwuY29tIiwianRpIjoiMzVmODI1ZmQtMGM3OC00YTYyLWE3OTEtNGNmZmNjZjUwYjU3IiwidWlkIjoiOTRjZjRkNWEtOTdmNi00NDU3LWIzMzQtODI0MDgwMDdlYmM2IiwiaXNfYWRtaW4iOiJmYWxzZSIsImV4cCI6MTc4MzA3Nzg2OSwiaXNzIjoiR2l2ZUNoYWluIiwiYXVkIjoiR2l2ZUNoYWluVXNlcnMifQ.0axd9b_fYDF3cFK0f54eagp7k0h0cT-wRhWDw6mEZmw",
    "email": "momenbash4@gmail.com",
    "fullName": "mome albash",
    "userType": 0,
    "isAdmin": null,
    "userName": "momen00",
    "userStatus": 0,
    "roleId": null,
    "role": null,
    "permissions": null
  },
  "errors": null,
  "isSuccess": true
}
 */
import 'login_data_model.dart';

class LoginResponseModel {
  final String? message;
  final LoginData? data;
  final List<String>? errors;
  final bool isSuccess;

  LoginResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      message: json['message'] as String?,
      data: json['data'] != null
          ? LoginData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isSuccess: json['isSuccess'] as bool,
    );
  }
}
