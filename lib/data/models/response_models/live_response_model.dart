import 'package:dating_app/core/identifiers/response_identifiers/live_response_identifiers.dart';

class LiveResponseModel {
  final String? userId;
  final bool? isOnline;
  final String? title;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  LiveResponseModel({
    this.userId,
    this.isOnline,
    this.title,
    this.createdAt,
    this.updatedAt,
  });

  LiveResponseModel.fromJson(Map<String, dynamic> dataMap)
    : userId = dataMap[LiveResponseIdentifiers.userId],
      isOnline = dataMap[LiveResponseIdentifiers.isOnline],
      title = dataMap[LiveResponseIdentifiers.title],
      createdAt = dataMap[LiveResponseIdentifiers.createdAt],
      updatedAt = dataMap[LiveResponseIdentifiers.updatedAt];
}
