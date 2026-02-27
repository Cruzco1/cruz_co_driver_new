// To parse this JSON data, do
//
//     final loggedInUserResponse = loggedInUserResponseFromJson(jsonString);

import 'dart:convert';

LoggedInUserResponse loggedInUserResponseFromJson(String str) =>
    LoggedInUserResponse.fromJson(json.decode(str));

String loggedInUserResponseToJson(LoggedInUserResponse data) =>
    json.encode(data.toJson());

class LoggedInUserResponse {
  final LoggedInUserData? data;
  final int status;
  final String message;
  final String baseUrl;

  LoggedInUserResponse({
    required this.data,
    required this.status,
    required this.message,
    required this.baseUrl,
  });

  factory LoggedInUserResponse.fromJson(Map<String, dynamic> json) =>
      LoggedInUserResponse(
        data: json["data"] == null
            ? null
            : LoggedInUserData.fromJson(json["data"]),
        status: json["status"],
        message: json["message"],
        baseUrl: json["base_url"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "data": data!.toJson(),
        "status": status,
        "message": message,
        "base_url": baseUrl,
      };
}

class LoggedInUserData {
  Driver driver;
  String totalEarning;
  int acceptence;
  int cancelation;
  String rating;
  bool isOnline;

  LoggedInUserData(
      {required this.driver,
      required this.totalEarning,
      required this.acceptence,
      required this.cancelation,
      required this.rating,
      required this.isOnline});

  factory LoggedInUserData.fromJson(Map<String, dynamic> json) =>
      LoggedInUserData(
        driver: Driver.fromJson(json["driver"]),
        totalEarning: json["total_earning"],
        acceptence: json["acceptence"],
        cancelation: json["cancelation"],
        rating: json["rating"],
        isOnline: json["is_online"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "driver": driver.toJson(),
        "total_earning": totalEarning,
        "acceptence": acceptence,
        "cancelation": cancelation,
        "rating": rating,
        "is_online": isOnline,
      };
}

class Driver {
  final int id;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  final String password;
  final String serviceId;
  final dynamic dateOfBirth;
  late final String profileImage;
  final String frontLicenceImage;
  final String backLicenceImage;
  final String deviceToken;
  final int approved;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Vehicle? vehicle;

  Driver({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.password,
    required this.serviceId,
    required this.dateOfBirth,
    required this.profileImage,
    required this.frontLicenceImage,
    required this.backLicenceImage,
    required this.deviceToken,
    required this.approved,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.vehicle,
  });

  factory Driver.fromJson(Map<String, dynamic> json) => Driver(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        phone: json["phone"],
        email: json["email"],
        password: json["password"],
        serviceId: json["service_id"].toString(),
        dateOfBirth: json["date_of_birth"],
        profileImage: json["profile_image"],
        frontLicenceImage: json["front_licence_image"],
        backLicenceImage: json["back_licence_image"],
        deviceToken: json["device_token"],
        approved: json["approved"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        vehicle:
            json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "phone": phone,
        "email": email,
        "password": password,
        "service_id": serviceId,
        "date_of_birth": dateOfBirth,
        "profile_image": profileImage,
        "front_licence_image": frontLicenceImage,
        "back_licence_image": backLicenceImage,
        "device_token": deviceToken,
        "approved": approved,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "vehicle": vehicle?.toJson(),
      };
}

class Vehicle {
  final int id;
  final String driverId;
  final String number;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Image> images;

  Vehicle({
    required this.id,
    required this.driverId,
    required this.number,
    required this.createdAt,
    required this.updatedAt,
    required this.images,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
        id: json["id"],
        driverId: json["driver_id"].toString(),
        number: json["number"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        images: List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "driver_id": driverId,
        "number": number,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "images": List<dynamic>.from(images.map((x) => x.toJson())),
      };
}

class Image {
  final int id;
  final String imageableId;
  final String imageableType;
  final String filename;
  final DateTime createdAt;
  final DateTime updatedAt;

  Image({
    required this.id,
    required this.imageableId,
    required this.imageableType,
    required this.filename,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
        id: json["id"],
        imageableId: json["imageable_id"].toString(),
        imageableType: json["imageable_type"],
        filename: json["filename"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "imageable_id": imageableId,
        "imageable_type": imageableType,
        "filename": filename,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
