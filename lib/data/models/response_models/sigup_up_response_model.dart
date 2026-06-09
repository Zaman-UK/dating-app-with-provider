import 'package:dating_app/core/identifiers/response_identifiers/signup_response_identifiers.dart';

class SignupResponseModel {
  final String? userId;

  SignupResponseModel(this.userId);

  SignupResponseModel.fromJson(Map<String, dynamic> dataMap)
    : userId = dataMap[SignupResponseIdentifiers.userId];
}
