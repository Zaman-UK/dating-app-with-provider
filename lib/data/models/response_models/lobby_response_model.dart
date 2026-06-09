import 'package:dating_app/core/identifiers/response_identifiers/lobby_response_identifiers.dart';

class LobbyResponseModel {
  final String? userId;
  final bool? isOnline;
  final DateTime? lastSeen;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  LobbyResponseModel({
    this.userId,
    this.isOnline,
    this.lastSeen,
    this.createdAt,
    this.updatedAt,
  });

  LobbyResponseModel.fromJson(Map<String, dynamic> dataMap)
    : userId = dataMap[LobbyResponseIdentifiers.userId],
      isOnline = dataMap[LobbyResponseIdentifiers.isOnline],
      lastSeen = dataMap[LobbyResponseIdentifiers.lastSeen],
      createdAt = dataMap[LobbyResponseIdentifiers.createdAt],
      updatedAt = dataMap[LobbyResponseIdentifiers.updatedAt];
}
