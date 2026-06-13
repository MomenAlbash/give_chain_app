// models/sign_up _request_body.dart
class SignUpRequestBody {
  final String firstName;
  final String lastName;
  final String userName;
  final String password;
  final String email;
  final DateTime birthDate;
  final String nationalNumber;
  final String countryId;
  final String cityId;
  final int genderId;
  final bool isAdmin;
  final String roleId;
  final String imageUrl;

  SignUpRequestBody({
    required this.firstName,
    required this.lastName,   
    required this.birthDate,
    required this.nationalNumber,
   this.countryId='',
     this.cityId='',
    required this.genderId,
     this.isAdmin=false,
     this.roleId='',
    required this.imageUrl,
    required this.userName,
    required this.password,
    required this.email,
  });

  factory SignUpRequestBody.fromJson(Map<String, dynamic> json) {
    return SignUpRequestBody(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      userName: json['userName'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      nationalNumber: json['nationalNumber'] as String,
      countryId: json['countryId'] as String,
      cityId: json['cityId'] as String,
      genderId: json['genderId'] as int,
      isAdmin: json['isAdmin'] as bool,
      roleId: json['roleId'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'userName': userName,
      'email': email,
      'password': password,
      'birthDate': birthDate.toIso8601String(),
      'nationalNumber': nationalNumber,
      'countryId': countryId,
      'cityId': cityId,
      'genderId': genderId,
      'isAdmin': isAdmin,
      'roleId': roleId,
      'imageUrl': imageUrl,
    };
  }

  SignUpRequestBody copyWith({
    String? firstName,
    String? lastName,
    String? nationalNumber,
    String? countryId,     
    
    DateTime? birthDate,  

    String? cityId,
    int? genderId,
    bool? isAdmin,  
    String? roleId,
    String? imageUrl,   
    String? userName,
    String? password,
    String? email,
  }) {
    return SignUpRequestBody(
        birthDate: birthDate  ?? this.birthDate,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,    
        nationalNumber: nationalNumber ?? this.nationalNumber,  
      countryId: countryId ?? this.countryId,
      cityId: cityId ?? this.cityId
      ,genderId: genderId ?? this.genderId,
      isAdmin: isAdmin ?? this.isAdmin,   
      roleId: roleId ?? this.roleId,
      imageUrl: imageUrl ?? this.imageUrl,
      email: email ?? this.email,
      userName: userName ?? this.userName,
      password: password ?? this.password,
    );
  }
}
