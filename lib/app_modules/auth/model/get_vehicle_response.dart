// // To parse this JSON data, do
// //
// //     final vehiclesResponse = vehiclesResponseFromJson(jsonString);

// import 'dart:convert';

// VehiclesResponse vehiclesResponseFromJson(String str) => VehiclesResponse.fromJson(json.decode(str));

// String vehiclesResponseToJson(VehiclesResponse data) => json.encode(data.toJson());

// class VehiclesResponse {
//   int? statusCode;
//   String? message;
//   List<VehiclesData>? data;

//   VehiclesResponse({
//     this.statusCode,
//     this.message,
//     this.data,
//   });

//   factory VehiclesResponse.fromJson(Map<String, dynamic> json) => VehiclesResponse(
//     statusCode: json["status_code"],
//     message: json["message"],
//     data: json["data"] == null ? [] : List<VehiclesData>.from(json["data"]!.map((x) => VehiclesData.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "status_code": statusCode,
//     "message": message,
//     "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
//   };
// }

// class VehiclesData {
//   int? id;
//   String? name;
//   String? logo;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   VehiclesData({
//     this.id,
//     this.name,
//     this.logo,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory VehiclesData.fromJson(Map<String, dynamic> json) => VehiclesData(
//     id: json["id"],
//     name: json["name"],
//     logo: json["logo"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "logo": logo,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }
import 'dart:convert';

VehiclesResponse vehiclesResponseFromJson(String str) =>
    VehiclesResponse.fromJson(json.decode(str));

String vehiclesResponseToJson(VehiclesResponse data) =>
    json.encode(data.toJson());

class VehiclesResponse {
  int? statusCode;
  String? message;
  VehiclesMainData? data;

  VehiclesResponse({
    this.statusCode,
    this.message,
    this.data,
  });

  factory VehiclesResponse.fromJson(Map<String, dynamic> json) =>
      VehiclesResponse(
        statusCode: json["status_code"],
        message: json["message"],
        data:
            json["data"] == null ? null : VehiclesMainData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status_code": statusCode,
        "message": message,
        "data": data?.toJson(),
      };
}

class VehiclesMainData {
  List<VehiclesData>? vehicles;
  int? serviceFee;
  List<VehicleCategory>? vehicleCategory;

  VehiclesMainData({
    this.vehicles,
    this.serviceFee,
    this.vehicleCategory,
  });

  factory VehiclesMainData.fromJson(Map<String, dynamic> json) =>
      VehiclesMainData(
        vehicles: json["vehicles"] == null
            ? []
            : List<VehiclesData>.from(
                json["vehicles"].map((x) => VehiclesData.fromJson(x))),
        serviceFee: json["service_fee"],
        vehicleCategory: json["vehicle_category"] == null
            ? []
            : List<VehicleCategory>.from(json["vehicle_category"]
                .map((x) => VehicleCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "vehicles": vehicles == null
            ? []
            : List<dynamic>.from(vehicles!.map((x) => x.toJson())),
        "service_fee": serviceFee,
        "vehicle_category": vehicleCategory == null
            ? []
            : List<dynamic>.from(vehicleCategory!.map((x) => x.toJson())),
      };
}

class VehiclesData {
  int? id;
  String? name;
  String? logo;
  DateTime? createdAt;
  DateTime? updatedAt;
  Fare? fare;

  VehiclesData({
    this.id,
    this.name,
    this.logo,
    this.createdAt,
    this.updatedAt,
    this.fare,
  });

  factory VehiclesData.fromJson(Map<String, dynamic> json) => VehiclesData(
        id: json["id"],
        name: json["name"],
        logo: json["logo"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        fare: json["fare"] == null ? null : Fare.fromJson(json["fare"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "logo": logo,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "fare": fare?.toJson(),
      };
}

class Fare {
  int? id;
  int? vehicleId;
  double? baseFare;
  double? distanceUnit;
  double? timeUnit;
  double? driverCommission;
  DateTime? createdAt;
  DateTime? updatedAt;

  Fare({
    this.id,
    this.vehicleId,
    this.baseFare,
    this.distanceUnit,
    this.timeUnit,
    this.driverCommission,
    this.createdAt,
    this.updatedAt,
  });

  factory Fare.fromJson(Map<String, dynamic> json) => Fare(
        id: json["id"],
        vehicleId: json["vehicle_id"],
        baseFare: (json["base_fare"] ?? 0).toDouble(),
        distanceUnit: (json["distance_unit"] ?? 0).toDouble(),
        timeUnit: (json["time_unit"] ?? 0).toDouble(),
        driverCommission: (json["driver_commission"] ?? 0).toDouble(),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "vehicle_id": vehicleId,
        "base_fare": baseFare,
        "distance_unit": distanceUnit,
        "time_unit": timeUnit,
        "driver_commission": driverCommission,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class VehicleCategory {
  int? id;
  String? type;
  DateTime? createdAt;
  DateTime? updatedAt;

  VehicleCategory({
    this.id,
    this.type,
    this.createdAt,
    this.updatedAt,
  });

  factory VehicleCategory.fromJson(Map<String, dynamic> json) =>
      VehicleCategory(
        id: json["id"],
        type: json["type"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
