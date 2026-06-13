	
// create Response body
/*Download
{
  "message": null,
  "data": {
    "userId": "94cf4d5a-97f6-4457-b334-82408007ebc6",
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI5NGNmNGQ1YS05N2Y2LTQ0NTctYjMzNC04MjQwODAwN2ViYzYiLCJlbWFpbCI6Im1vbWVuYmFzaDRAZ21haWwuY29tIiwianRpIjoiY2E0NTBhZDItNWY4My00OGI0LWI3MTMtYTFhYzdiODUxNTdjIiwidWlkIjoiOTRjZjRkNWEtOTdmNi00NDU3LWIzMzQtODI0MDgwMDdlYmM2IiwiaXNfYWRtaW4iOiJmYWxzZSIsImV4cCI6MTc4MzA3Njc1MywiaXNzIjoiR2l2ZUNoYWluIiwiYXVkIjoiR2l2ZUNoYWluVXNlcnMifQ.x0LCbkAXQ4DLT8IQQhSscrJpBl0Jkm6sgLE4IMLFQeI",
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
class SignUpResponseModel {
  final String? message;
  final SignUpData? data;
  final List<String>? errors;
  final bool isSuccess;

  SignUpResponseModel({
    this.message,
    this.data,
    this.errors,
    required this.isSuccess,
  });

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    return SignUpResponseModel(
      message: json['message'] as String?,
      data: json['data'] != null
          ? SignUpData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isSuccess: json['isSuccess'] as bool,
    );
  }
} 
class SignUpData {
  final String userId;
  final String token;
  final String email;
  final String fullName;
  final int userType;
  final bool? isAdmin;
  final String userName;
  final int userStatus;
  final String? roleId;
  final String? role;
  final List<String>? permissions;

  SignUpData({
    required this.userId,
    required this.token,
    required this.email,
    required this.fullName,
    required this.userType,
    this.isAdmin,
    required this.userName,
    required this.userStatus,
    this.roleId,
    this.role,
    this.permissions,
  });

  factory SignUpData.fromJson(Map<String, dynamic> json) {
    return SignUpData(
      userId: json['userId'] as String,
      token: json['token'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      userType: json['userType'] as int,
      isAdmin: json['isAdmin'] as bool?,
      userName: json['userName'] as String,
      userStatus: json['userStatus'] as int,
      roleId: json['roleId'] as String?,
      role: json['role'] as String?,
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}
