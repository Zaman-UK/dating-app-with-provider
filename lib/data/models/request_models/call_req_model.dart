import 'package:dating_app/core/identifiers/request_identifiers/call_req_identifiers.dart';

import '../../../core/utils/call_type.dart';


class CallRequestModel {
  final String? callId;
  final String? callerId;
  final String? receiverId;
  final CallType callType;
  final String? channelName;
  final bool isAccepted;
  final bool isEnded;
  final DateTime? startedAt;
  final DateTime? endedAt;

  CallRequestModel({
    this.callId,
    this.callerId,
    this.receiverId,
    required this.callType,
    this.channelName,
    this.startedAt,
    this.endedAt,
    this.isAccepted = false,
    this.isEnded = false,
  });

  Map<String, dynamic> toJson() => {
    CallRequestIdentifiers.callId: callId,
    CallRequestIdentifiers.callerId: callerId,
    CallRequestIdentifiers.receiverId: receiverId,
    CallRequestIdentifiers.callType: callType.name, // enum -> string
    CallRequestIdentifiers.channelName: channelName,
    CallRequestIdentifiers.isAccepted: isAccepted,
    CallRequestIdentifiers.isEnded: isEnded,
    CallRequestIdentifiers.startedAt: startedAt?.toIso8601String(),
    CallRequestIdentifiers.endedAt: endedAt?.toIso8601String(),
  };
}
