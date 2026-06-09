import '../../../core/identifiers/response_identifiers/login_response_identifiers.dart';

class LoginResponseModel {
  final String? userId;

  final String? sessionId;
  final String? jwtToken;

  LoginResponseModel({this.userId, this.sessionId, this.jwtToken});

  LoginResponseModel.fromJson(Map<String, dynamic> dataMap)
    : userId = dataMap[LoginResponseIdentifiers.userId],

      sessionId = dataMap[LoginResponseIdentifiers.sessionId],
      jwtToken = dataMap[LoginResponseIdentifiers.jtwToken];
}
