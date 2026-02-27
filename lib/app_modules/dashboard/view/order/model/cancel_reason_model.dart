// To parse this JSON data, do
//
//     final cancelReasons = cancelReasonsFromJson(jsonString);

import 'dart:convert';

CancelReasons cancelReasonsFromJson(String str) =>
    CancelReasons.fromJson(json.decode(str));

String cancelReasonsToJson(CancelReasons data) => json.encode(data.toJson());

class CancelReasons {
  int status;
  List<CancelReason> data;

  CancelReasons({
    required this.status,
    required this.data,
  });

  factory CancelReasons.fromJson(Map<String, dynamic> json) => CancelReasons(
        status: json["status"],
        data: List<CancelReason>.from(
            json["data"].map((x) => CancelReason.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class CancelReason {
  int id;
  String reason;
  int type;
  DateTime createdAt;
  DateTime updatedAt;

  CancelReason({
    required this.id,
    required this.reason,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CancelReason.fromJson(Map<String, dynamic> json) => CancelReason(
        id: json["id"],
        reason: json["reason"],
        type: json["type"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "reason": reason,
        "type": type,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
