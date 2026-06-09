import 'package:dating_app/core/identifiers/response_identifiers/my_like_response_identifiers.dart';

class MyLikeResponseModel {
  final String? likerId;
  final String? likedId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  MyLikeResponseModel({
    this.likerId,
    this.likedId,
    this.createdAt,
    this.updatedAt,
  });

  MyLikeResponseModel.fromJson(Map<String, dynamic> dataMap)
    : likerId = dataMap[MyLikeResponseIdentifiers.likerId],
      likedId = dataMap[MyLikeResponseIdentifiers.likedId],
      createdAt = dataMap[MyLikeResponseIdentifiers.createdAt],
      updatedAt = dataMap[MyLikeResponseIdentifiers.updatedAt];
}
