// To parse this JSON data, do
//
//     final singleOrderDetailModel = singleOrderDetailModelFromJson(jsonString);

import 'dart:convert';

import 'package:dropper/app_modules/home/model/new_order_model.dart';

ManifestItem singleOrderDetailModelFromJson(String str) =>
    ManifestItem.fromJson(json.decode(str));

String singleOrderDetailModelToJson(ManifestItem data) =>
    json.encode(data.toJson());

class ManifestItem {
  int? statusCode;
  String? message;
  NewOrder? data;

  ManifestItem({
    this.statusCode,
    this.message,
    this.data,
  });

  factory ManifestItem.fromJson(Map<String, dynamic> json) => ManifestItem(
        statusCode: json["status_code"],
        message: json["message"],
        data: json["data"] == null ? null : NewOrder.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status_code": statusCode,
        "message": message,
        "data": data?.toJson(),
      };
}
