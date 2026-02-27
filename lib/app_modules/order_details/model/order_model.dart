// To parse this JSON data, do
//
//     final singleOrderDetailModel = singleOrderDetailModelFromJson(jsonString);

import 'dart:convert';

import 'package:dropper/app_modules/home/model/new_order_model.dart';

SingleOrderDetailModel singleOrderDetailModelFromJson(String str) => SingleOrderDetailModel.fromJson(json.decode(str));

String singleOrderDetailModelToJson(SingleOrderDetailModel data) => json.encode(data.toJson());

class SingleOrderDetailModel {
  int? statusCode;
  String? message;
  NewOrder? data;

  SingleOrderDetailModel({
    this.statusCode,
    this.message,
    this.data,
  });

  factory SingleOrderDetailModel.fromJson(Map<String, dynamic> json) => SingleOrderDetailModel(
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
