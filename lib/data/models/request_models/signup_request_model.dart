import '../../../core/identifiers/request_identifiers/signup_request_identifiers.dart';

class SignupRequestModel {
  final String userId;
  final String email;
  final String password;

  SignupRequestModel({
    required this.userId,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    SignupRequestIdentifiers.userId: userId,
    SignupRequestIdentifiers.email: email,
    SignupRequestIdentifiers.password: password,
  };
}
