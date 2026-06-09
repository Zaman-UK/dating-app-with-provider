import 'package:dating_app/core/identifiers/response_identifiers/call_res_identifiers.dart';

import '../../../core/utils/call_type.dart';

class CallResponseModel {
  final String? callId;
  final String? callerId;
  final String? receiverId;
  final CallType? callType;
  final String? channelName;
  final bool isAccepted;
  final bool isEnded;
  final DateTime? startedAt;
  final DateTime? endedAt;

  CallResponseModel({
    this.callId,
    this.callerId,
    this.receiverId,
    this.callType,
    this.channelName,
    this.isAccepted = false,
    this.isEnded = false,
    this.startedAt,
    this.endedAt,
  });

  factory CallResponseModel.fromJson(Map<String, dynamic> dataMap) {
    return CallResponseModel(
      callId: dataMap[CallResponseIdentifiers.callId] as String?,
      callerId: dataMap[CallResponseIdentifiers.callerId] as String?,
      receiverId: dataMap[CallResponseIdentifiers.receiverId] as String?,
      callType: _parseCallType(
        dataMap[CallResponseIdentifiers.callType] as String?,
      ),
      channelName: dataMap[CallResponseIdentifiers.channelName] as String?,
      isAccepted: dataMap[CallResponseIdentifiers.isAccepted] as bool? ?? false,
      isEnded: dataMap[CallResponseIdentifiers.isEnded] as bool? ?? false,
      startedAt: dataMap[CallResponseIdentifiers.startedAt] != null
          ? DateTime.tryParse(
              dataMap[CallResponseIdentifiers.startedAt] as String,
            )
          : null,
      endedAt: dataMap[CallResponseIdentifiers.endedAt] != null
          ? DateTime.tryParse(
              dataMap[CallResponseIdentifiers.endedAt] as String,
            )
          : null,
    );
  }

  // Helper to convert string to enum
  static CallType? _parseCallType(String? value) {
    if (value == null) return null;
    return CallType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => CallType.audio, // default fallback
    );
  }
}
