// To parse this JSON data, do
//
//     final authModel = authModelFromJson(jsonString);

import 'dart:convert';

AuthModel authModelFromJson(String str) => AuthModel.fromJson(json.decode(str));

String authModelToJson(AuthModel data) => json.encode(data.toJson());

class AuthModel {
  int? statusCode;
  String? message;
  UserAuthData? data;

  AuthModel({
    this.statusCode,
    this.message,
    this.data,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
        statusCode: json["status_code"],
        message: json["message"],
        data: json["data"] == null ? null : UserAuthData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status_code": statusCode,
        "message": message,
        "data": data?.toJson(),
      };
}

class UserAuthData {
  int? id;
  String? firstName;
  String? lastName;
  String? middleName;
  String? email;
  dynamic connectAccount;
  dynamic gender;
  dynamic deviceToken;
  String? phone;
  DateTime? dateOfBirth;
  dynamic image;
  dynamic socailToken;
  String? type;
  int? otpCode;
  int? isVerified;
  bool? status;
  String? token;
  DateTime? createdAt;
  DateTime? updatedAt;
  Driver? driver;

  UserAuthData({
    this.id,
    this.firstName,
    this.lastName,
    this.middleName,
    this.email,
    this.connectAccount,
    this.gender,
    this.deviceToken,
    this.phone,
    this.dateOfBirth,
    this.image,
    this.socailToken,
    this.type,
    this.otpCode,
    this.isVerified,
    this.status,
    this.token,
    this.createdAt,
    this.updatedAt,
    this.driver,
  });

  factory UserAuthData.fromJson(Map<String, dynamic> json) => UserAuthData(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        middleName: json["middle_name"],
        email: json["email"],
        connectAccount: json["connect_account"],
        gender: json["gender"],
        deviceToken: json["device_token"],
        phone: json["phone"],
        dateOfBirth: json["date_of_birth"] == null
            ? null
            : DateTime.parse(json["date_of_birth"]),
        image: json["image"],
        socailToken: json["socail_token"],
        type: json["type"],
        otpCode: json["otp_code"],
        isVerified: json["is_verified"],
        token: json["token"],
        status: json["status_code"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        driver: json["driver"] == null ? null : Driver.fromJson(json["driver"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "middle_name": middleName,
        "email": email,
        "connect_account": connectAccount,
        "gender": gender,
        "device_token": deviceToken,
        "phone": phone,
        "date_of_birth": dateOfBirth?.toIso8601String(),
        // "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
        "image": image,
        "socail_token": socailToken,
        "type": type,
        "otp_code": otpCode,
        "is_verified": isVerified,
        "token": token,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "driver": driver?.toJson(),
      };
}

class Driver {
  int? id;
  int? userId;
  // dynamic firstName;
  // dynamic lastName;
  // dynamic middleName;
  // dynamic phone;
  // dynamic dateOfBirth;
  // dynamic profileImage;
  // dynamic currentLat;
  // dynamic currentLng;
  String? frontLicenceImage;
  String? backLicenceImage;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DriverAdress? driverAdress;
  DriverVehicle? driverVehicle;

  Driver({
    this.id,
    this.userId,
    // this.firstName,
    // this.lastName,
    // this.middleName,
    // this.phone,
    // this.dateOfBirth,
    // this.profileImage,
    // this.currentLat,
    // this.currentLng,
    this.frontLicenceImage,
    this.backLicenceImage,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.driverAdress,
    this.driverVehicle,
  });

  factory Driver.fromJson(Map<String, dynamic> json) => Driver(
        id: json["id"],
        userId: json["user_id"],
        // firstName: json["first_name"],
        // lastName: json["last_name"],
        // middleName: json["middle_name"],
        // phone: json["phone"],
        // dateOfBirth: json["date_of_birth"],
        // profileImage: json["profile_image"],
        // currentLat: json["current_lat"],
        // currentLng: json["current_lng"],
        frontLicenceImage: json["front_licence_image"],
        backLicenceImage: json["back_licence_image"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        driverAdress: json["driver_address"] == null
            ? null
            : DriverAdress.fromJson(json["driver_address"]),
        driverVehicle: json["driver_vehicle"] == null
            ? null
            : DriverVehicle.fromJson(json["driver_vehicle"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        // "first_name": firstName,
        // "last_name": lastName,
        // "middle_name": middleName,
        // "phone": phone,
        // "date_of_birth": dateOfBirth,
        // "profile_image": profileImage,
        // "current_lat": currentLat,
        // "current_lng": currentLng,
        "front_licence_image": frontLicenceImage,
        "back_licence_image": backLicenceImage,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "driver_address": driverAdress?.toJson(),
        "driver_vehicle": driverVehicle?.toJson(),
      };
}

class DriverAdress {
  int? id;
  int? driverId;
  String? address;
  String? lat;
  String? lng;
  dynamic apartment;
  String? city;
  String? country;
  String? state;
  String? zipCode;
  DateTime? createdAt;
  DateTime? updatedAt;

  DriverAdress({
    this.id,
    this.driverId,
    this.address,
    this.lat,
    this.lng,
    this.apartment,
    this.city,
    this.country,
    this.state,
    this.zipCode,
    this.createdAt,
    this.updatedAt,
  });

  factory DriverAdress.fromJson(Map<String, dynamic> json) => DriverAdress(
        id: json["id"],
        driverId: json["driver_id"],
        address: json["address"],
        lat: json["lat"],
        lng: json["lng"],
        apartment: json["apartment"],
        city: json["city"],
        country: json["country"],
        state: json["state"],
        zipCode: json["zip_code"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "driver_id": driverId,
        "address": address,
        "lat": lat,
        "lng": lng,
        "apartment": apartment,
        "city": city,
        "country": country,
        "state": state,
        "zip_code": zipCode,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class DriverVehicle {
  int? id;
  int? driverId;
  int? vehicleId;
  String? vehicleNumber;
  DateTime? createdAt;
  DateTime? updatedAt;
  Vehicle? vehicle;
  List<VehicleImage>? vehicleImages;

  DriverVehicle({
    this.id,
    this.driverId,
    this.vehicleId,
    this.vehicleNumber,
    this.createdAt,
    this.updatedAt,
    this.vehicle,
    this.vehicleImages,
  });

  factory DriverVehicle.fromJson(Map<String, dynamic> json) => DriverVehicle(
        id: json["id"],
        driverId: json["driver_id"],
        vehicleId: json["vehicle_id"],
        vehicleNumber: json["vehicle_number"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        vehicle:
            json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
        vehicleImages: json["vehicle_images"] == null
            ? []
            : List<VehicleImage>.from(
                json["vehicle_images"]!.map((x) => VehicleImage.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "driver_id": driverId,
        "vehicle_id": vehicleId,
        "vehicle_number": vehicleNumber,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "vehicle": vehicle?.toJson(),
        "vehicle_images": vehicleImages == null
            ? []
            : List<dynamic>.from(vehicleImages!.map((x) => x.toJson())),
      };
}

class Vehicle {
  int? id;
  String? name;
  String? logo;
  dynamic createdAt;
  dynamic updatedAt;

  Vehicle({
    this.id,
    this.name,
    this.logo,
    this.createdAt,
    this.updatedAt,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
        id: json["id"],
        name: json["name"],
        logo: json["logo"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "logo": logo,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class VehicleImage {
  int? id;
  int? driverId;
  int? driverVehicleId;
  String? vehicleImage;
  DateTime? createdAt;
  DateTime? updatedAt;

  VehicleImage({
    this.id,
    this.driverId,
    this.driverVehicleId,
    this.vehicleImage,
    this.createdAt,
    this.updatedAt,
  });

  factory VehicleImage.fromJson(Map<String, dynamic> json) => VehicleImage(
        id: json["id"],
        driverId: json["driver_id"],
        driverVehicleId: json["driver_vehicle_id"],
        vehicleImage: json["vehicle_image"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "driver_id": driverId,
        "driver_vehicle_id": driverVehicleId,
        "vehicle_image": vehicleImage,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
