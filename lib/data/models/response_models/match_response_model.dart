import 'package:dating_app/core/identifiers/response_identifiers/match_response_identifiers.dart';

class MatchResponseModel {
  final String? user1Id;
  final String? user2Id;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  MatchResponseModel({
    this.user1Id,
    this.user2Id,
    this.createdAt,
    this.updatedAt,
  });

  MatchResponseModel.fromJson(Map<String, dynamic> dataMap)
    : user1Id = dataMap[MatchResponseIdentifiers.user1Id],
      user2Id = dataMap[MatchResponseIdentifiers.user2Id],
      createdAt = dataMap[MatchResponseIdentifiers.createdAt],
      updatedAt = dataMap[MatchResponseIdentifiers.updatedAt];
}
