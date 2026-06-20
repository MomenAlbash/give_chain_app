class ProfileUser {
  final String id;
  final String email;
  final String userName;
  final String? roleName;
  final bool isAdmin;
  final int status;

  ProfileUser({
    required this.id,
    required this.email,
    required this.userName,
    this.roleName,
    required this.isAdmin,
    required this.status,
  });

  factory ProfileUser.fromJson(Map<String, dynamic> json) {
    return ProfileUser(
      id: json['id'] as String,
      email: json['email'] as String,
      userName: json['userName'] as String,
      roleName: json['roleName'] as String?,
      isAdmin: json['isAdmin'] as bool,
      status: json['status'] as int,
    );
  }
}
