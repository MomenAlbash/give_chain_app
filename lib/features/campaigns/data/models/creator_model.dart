class CreatorModel {
  final String id;
  final String? userName;
  final String? email;
  final bool isCharityUser;

  CreatorModel({
    required this.id,
    this.userName,
    this.email,
    this.isCharityUser = false,
  });

  factory CreatorModel.fromJson(Map<String, dynamic> json) {
    return CreatorModel(
      id: json['id']?.toString() ?? '',
      userName: json['userName']?.toString(),
      email: json['email']?.toString(),
      isCharityUser: json['isCharityUser'] == true,
    );
  }
}
