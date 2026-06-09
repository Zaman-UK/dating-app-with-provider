import '../../../core/identifiers/request_identifiers/LoginRequestIdentifiers.dart';

class LoginRequestModel {
  final String? email;
  final String? password;

  LoginRequestModel({this.email, this.password});

  Map<String, dynamic> toJson() => {
    LoginRequestIdentifiers.email: email,
    LoginRequestIdentifiers.password: password,
  };
}
