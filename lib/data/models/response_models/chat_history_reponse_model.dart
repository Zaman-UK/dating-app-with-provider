import 'package:dating_app/core/identifiers/response_identifiers/chat_history_response_identifiers.dart';

class ChatHistoryResponseModel {
  final String? chatId;
  final String? senderId;
  final String? receiverId;
  final String? message;
  final String? type;
  final String? deletedBy;
  final String? isClear;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ChatHistoryResponseModel({
    this.chatId,
    this.senderId,
    this.receiverId,
    this.message,
    this.type,
    this.deletedBy,
    this.isClear,
    this.createdAt,
    this.updatedAt,
  });

  ChatHistoryResponseModel.fromJson(Map<String, dynamic> dataMap)
    : chatId = dataMap[ChatHistoryResponseIdentifiers.chatId],
      senderId = dataMap[ChatHistoryResponseIdentifiers.senderId],
      receiverId = dataMap[ChatHistoryResponseIdentifiers.receiverId],
      message = dataMap[ChatHistoryResponseIdentifiers.message],
      type = dataMap[ChatHistoryResponseIdentifiers.type],
      deletedBy = dataMap[ChatHistoryResponseIdentifiers.deletedBy],
      isClear = dataMap[ChatHistoryResponseIdentifiers.isClear],
      createdAt = dataMap[ChatHistoryResponseIdentifiers.createdAt],
      updatedAt = dataMap[ChatHistoryResponseIdentifiers.updatedAt];
}
