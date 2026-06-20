import 'profile_user_model.dart';

class ProfileData {
  final String id;
  final String firstName;
  final String lastName;
  final String? nationalNumber;
  final DateTime? birthOfDate;
  final int userType;
  final int gender;
  final String? country;
  final String? city;
  final String? imagePath;
  final ProfileUser user;

  ProfileData({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.nationalNumber,
    this.birthOfDate,
    required this.userType,
    required this.gender,
    this.country,
    this.city,
    this.imagePath,
    required this.user,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      nationalNumber: json['nationalNumber'] as String?,
      birthOfDate: json['birthOfDate'] != null
          ? DateTime.parse(json['birthOfDate'] as String)
          : null,
      userType: json['userType'] as int,
      gender: json['gender'] as int,
      country: json['country'] as String?,
      city: json['city'] as String?,
      imagePath: json['imagePath'] as String?,
      user: ProfileUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}
