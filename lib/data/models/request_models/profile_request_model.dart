import '../../../core/identifiers/request_identifiers/profile_request_identifiers.dart';

class ProfileRequestModel {
  final String? userId;
  final String? name;
  final String? lastName;
  final String? email;
  final String? gender;
  final String? phone;
  final String? height;
  final String? countryCode;
  final String? interested;
  final String? hobbies;
  final String? bio;
  final String? avatar;
  final String? dateOfBirth;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfileRequestModel({
    this.userId,
    this.name,
    this.lastName,
    this.email,
    this.gender,
    this.phone,
    this.height,
    this.countryCode,
    this.interested,
    this.hobbies,
    this.bio,
    this.avatar,
    this.dateOfBirth,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      ProfileRequestIdentifiers.userId: userId,
      ProfileRequestIdentifiers.name: name,
      ProfileRequestIdentifiers.lastName: lastName,
      ProfileRequestIdentifiers.email: email,
      ProfileRequestIdentifiers.gender: gender,
      ProfileRequestIdentifiers.phone: phone,
      ProfileRequestIdentifiers.height: height,
      ProfileRequestIdentifiers.countryCode: countryCode,
      ProfileRequestIdentifiers.interested: interested,
      ProfileRequestIdentifiers.hobbies: hobbies,
      ProfileRequestIdentifiers.bio: bio,
      ProfileRequestIdentifiers.avatar: avatar,
      ProfileRequestIdentifiers.dateOfBirth: dateOfBirth,
      ProfileRequestIdentifiers.createdAt: createdAt?.toIso8601String(),
      ProfileRequestIdentifiers.updatedAt: updatedAt?.toIso8601String(),
    };
  }
}
