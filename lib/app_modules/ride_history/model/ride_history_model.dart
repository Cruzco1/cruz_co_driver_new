import 'dart:convert';

import '../../home/model/new_order_model.dart';

class Ride {
  final String id;
  final String pickupLocation;
  final String dropoffLocation;
  final DateTime dateTime;
  final double? fare; // Nullable with default 0.0
  final String? driverName; // Nullable with default empty string
  final double? distance; // Nullable with default 0.0
  final int? duration; // Nullable with default 0
  final String? paymentMethod; // Nullable with default empty string
  final String? vehicleType; // Nullable with default empty string
  final double? rating; // Nullable with default 0.0
  final double? deliveryFee; // Nullable with default 0.0
  final double? serviceFee; // Nullable with default 0.0
  final double? tip;

  Ride(
      {required this.id,
      required this.pickupLocation,
      required this.dropoffLocation,
      required this.dateTime,
      this.fare = 0.0,
      this.driverName = '',
      this.distance = 0.0,
      this.duration = 0,
      this.paymentMethod = '',
      this.vehicleType = '',
      this.rating = 0.0,
      this.deliveryFee = 0.0,
      this.serviceFee = 0.0,
      this.tip = 0.0});
}

/// Extension of Ride that includes map coordinates for pickup and dropoff locations
class MapRide extends Ride {
  final double pickupLatitude;
  final double pickupLongitude;
  final double dropoffLatitude;
  final double dropoffLongitude;

  MapRide({
    required super.id,
    required super.pickupLocation,
    required super.dropoffLocation,
    required super.dateTime,
    super.fare,
    super.driverName,
    super.distance,
    super.duration,
    super.paymentMethod,
    super.vehicleType,
    super.rating,
    super.deliveryFee,
    super.serviceFee,
    super.tip,
    required this.pickupLatitude,
    required this.pickupLongitude,
    required this.dropoffLatitude,
    required this.dropoffLongitude,
  });
}

OrderHistory singleOrderDetailModelFromJson(String str) =>
    OrderHistory.fromJson(json.decode(str));

String singleOrderDetailModelToJson(OrderHistory data) =>
    json.encode(data.toJson());

class OrderHistory {
  int? statusCode;
  String? message;
  NewOrder? data;

  OrderHistory({
    this.statusCode,
    this.message,
    this.data,
  });

  factory OrderHistory.fromJson(Map<String, dynamic> json) => OrderHistory(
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
