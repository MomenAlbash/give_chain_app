class LoginRequestModel {
  final String username;
  final String email;
  final String password;

  LoginRequestModel({
    required this.username,
    required this.email,
    required this.password,
  });

  factory LoginRequestModel.fromJson(Map<String, dynamic> json) {
    return LoginRequestModel(
      username: json['username'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'username': username, 'email': email, 'password': password};
  }

  LoginRequestModel copyWith({
    String? username,
    String? email,
    String? password,
  }) {
    return LoginRequestModel(
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
