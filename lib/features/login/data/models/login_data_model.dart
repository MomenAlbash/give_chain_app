class LoginData {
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

  LoginData({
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

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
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
