import '../../../core/identifiers/response_identifiers/profile_response_identifiers.dart';

class ProfileResponseModel {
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
  final DateTime? dateOfBirth;
  final DateTime? updatedAt;
  final String? createdAt;

  ProfileResponseModel({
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

  factory ProfileResponseModel.fromJson(Map<String, dynamic> data) {
    return ProfileResponseModel(
      userId: data[ProfileResponseIdentifiers.userId],
      name: data[ProfileResponseIdentifiers.name],
      lastName: data[ProfileResponseIdentifiers.lastName],
      email: data[ProfileResponseIdentifiers.email],
      gender: data[ProfileResponseIdentifiers.gender],
      phone: data[ProfileResponseIdentifiers.phone],
      height: data[ProfileResponseIdentifiers.height],
      countryCode: data[ProfileResponseIdentifiers.countryCode],
      interested: data[ProfileResponseIdentifiers.interested],
      hobbies: data[ProfileResponseIdentifiers.hobbies],
      bio: data[ProfileResponseIdentifiers.bio],
      avatar: data[ProfileResponseIdentifiers.avatar],
      dateOfBirth: data[ProfileResponseIdentifiers.dateOfBirth],
      createdAt: data[ProfileResponseIdentifiers.createdAt],
      updatedAt: data[ProfileResponseIdentifiers.updatedAt],
    );
  }
}
