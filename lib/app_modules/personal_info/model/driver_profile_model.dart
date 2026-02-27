// DriverProfile class
import '../../../Utils/app_imports/app_imports.dart';

class DriverProfile {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String? email;
  final String? stripeCustomerId;
  final String? stripeAccountId;
  final List<VehicleCategoryList>? vehicleCategoryList;
  final String? gender;
  final String? deviceToken;
  final String? phone;
  final String? image;
  final String? socialId;
  final String? dateOfBirth;
  final String? type;
  final String? otpCode;
  final int? isVerified;
  final bool? status;
  final String? createdAt;
  final String? updatedAt;
  final String? token;
  final List<Vehicle>? vehicleList;
  final Driver? driver;

  DriverProfile({
    this.id,
    this.firstName,
    this.lastName,
    this.middleName,
    this.vehicleCategoryList,
    this.email,
    this.stripeCustomerId,
    this.stripeAccountId,
    this.gender,
    this.deviceToken,
    this.phone,
    this.image,
    this.socialId,
    this.dateOfBirth,
    this.type,
    this.otpCode,
    this.isVerified,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.token,
    this.vehicleList,
    this.driver,
  });

  factory DriverProfile.fromJson(Map<String, dynamic> json) {
    try {
      return DriverProfile(
        id: json['id'],
        firstName: json['first_name'],
        lastName: json['last_name'],
        middleName: json['middle_name'],
        email: json['email'],
        stripeCustomerId: json['stripe_customer_id'],
        stripeAccountId: json['stripe_account_id'],
        gender: json['gender'],
        deviceToken: json['device_token'],
        phone: json['phone'] ?? '',
        image: json['image'],
        socialId: json['social_id'],
        dateOfBirth: json['date_of_birth'],
        type: json['type'],
        vehicleCategoryList: json['vehicleCategoryList'] != null
            ? (json['vehicleCategoryList'] as List)
                .map((item) => VehicleCategoryList.fromJson(item))
                .toList()
            : [],
        otpCode: json['otp_code'],
        isVerified: json['is_verified'],
        status: json['status'] is bool 
            ? json['status'] 
            : (json['status'] == 1 || json['status'] == '1' || json['status'] == true),
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        token: json['token'],
        vehicleList: json['vehicleList'] != null
            ? (json['vehicleList'] as List)
                .map((item) => Vehicle.fromJson(item))
                .toList()
            : [],
        driver: json['driver'] != null 
            ? Driver.fromJson(json['driver']) 
            : null,
      );
    } catch (e) {
      debugPrint('❌ Error parsing DriverProfile: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'middle_name': middleName,
      'email': email,
      'stripe_customer_id': stripeCustomerId,
      'stripe_account_id': stripeAccountId,
      'gender': gender,
      'device_token': deviceToken,
      'phone': phone,
      'image': image,
      'social_id': socialId,
      'date_of_birth': dateOfBirth,
      'type': type,
      'otp_code': otpCode,
      'is_verified': isVerified,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'token': token,
      'vehicleList': vehicleList?.map((item) => item.toJson()).toList(),
      'driver': driver?.toJson(),
    };
  }
}

// Driver class
class Driver {
  final int? id;
  final int? userId;
  final String? frontLicenceImage;
  final String? backLicenceImage;
  final String? insuranceImage;
  final String? status;
  final int? approved;
  final String? createdAt;
  final String? updatedAt;
  final DriverAddress? driverAddress;
  final DriverVehicle? driverVehicle;

  Driver({
    this.id,
    this.userId,
    this.frontLicenceImage,
    this.backLicenceImage,
    this.insuranceImage,
    this.status,
    this.approved,
    this.createdAt,
    this.updatedAt,
    this.driverAddress,
    this.driverVehicle,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    try {
      return Driver(
        id: json['id'],
        userId: json['user_id'],
        frontLicenceImage: json['front_licence_image'],
        backLicenceImage: json['back_licence_image'],
        insuranceImage: json['insurance_image'],
        status: json['status'],
        approved: json['approved'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        driverAddress: json['driver_address'] != null 
            ? DriverAddress.fromJson(json['driver_address']) 
            : null,
        driverVehicle: json['driver_vehicle'] != null 
            ? DriverVehicle.fromJson(json['driver_vehicle']) 
            : null,
      );
    } catch (e) {
      debugPrint('❌ Error parsing Driver: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'front_licence_image': frontLicenceImage,
      'back_licence_image': backLicenceImage,
      'insurance_image': insuranceImage,
      'status': status,
      'approved': approved,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'driver_address': driverAddress?.toJson(),
      'driver_vehicle': driverVehicle?.toJson(),
    };
  }
}

// DriverAddress class - FIXED VERSION
class DriverAddress {
  final int? id;
  final int? driverId;
  final String? address;
  final String? lat;
  final String? lng;
  final String? apartment;
  final String? city;
  final String? country;
  final String? state;
  final String? zipCode;
  final String? createdAt;
  final String? updatedAt;

  DriverAddress({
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

  factory DriverAddress.fromJson(Map<String, dynamic> json) {
    try {
      return DriverAddress(
        id: json['id'],
        driverId: json['driver_id'],
        address: json['address']?.toString() ?? '',
        lat: json['lat']?.toString() ?? '0.0',
        lng: json['lng']?.toString() ?? '0.0',
        apartment: json['apartment']?.toString(),
        city: json['city']?.toString() ?? '',
        country: json['country']?.toString() ?? '',
        state: json['state']?.toString() ?? '',
        zipCode: json['zip_code']?.toString() ?? '',
        createdAt: json['created_at']?.toString(),
        updatedAt: json['updated_at']?.toString(),
      );
    } catch (e) {
      debugPrint('❌ Error parsing DriverAddress: $e');
      debugPrint('JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'address': address,
      'lat': lat,
      'lng': lng,
      'apartment': apartment,
      'city': city,
      'country': country,
      'state': state,
      'zip_code': zipCode,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
class VehicleCategoryList {
  final int? id;
  final String? type;
  final String? createdAt;
  final String? updatedAt;

  VehicleCategoryList({
    this.id,
    this.type,
    this.createdAt,
    this.updatedAt,
  });

  factory VehicleCategoryList.fromJson(Map<String, dynamic> json) {
    try {
      return VehicleCategoryList(
        id: json['id'],
        type: json['type'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
      );
    } catch (e) {
      debugPrint('❌ Error parsing VehicleCategory: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// DriverVehicle class
class DriverVehicle {
  final int? id;
  final int? driverId;
  final int? vehicleId;
  final String? vehicleNumber;
  final int? vehicleCategoryId;

  final String? createdAt;
  final String? updatedAt;
  final Vehicle? vehicle;
  final List<VehicleImage>? vehicleImages;

  DriverVehicle({
    this.id,
    this.driverId,
    this.vehicleCategoryId,
    this.vehicleId,
    this.vehicleNumber,
    this.createdAt,
    this.updatedAt,
    this.vehicle,
    this.vehicleImages,
  });

  factory DriverVehicle.fromJson(Map<String, dynamic> json) {
    try {
      return DriverVehicle(
        id: json['id'],
        driverId: json['driver_id'],
        vehicleId: json['vehicle_id'],
        vehicleNumber: json['vehicle_number']?.toString(),
        vehicleCategoryId: json['vehicle_category_id'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        vehicle: json['vehicle'] != null 
            ? Vehicle.fromJson(json['vehicle']) 
            : null,
        vehicleImages: json['vehicle_images'] != null
            ? (json['vehicle_images'] as List)
                .map((item) => VehicleImage.fromJson(item))
                .toList()
            : [],
      );
    } catch (e) {
      debugPrint('❌ Error parsing DriverVehicle: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'vehicle_id': vehicleId,
      'vehicle_number': vehicleNumber,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'vehicle': vehicle?.toJson(),
      'vehicle_images': vehicleImages?.map((item) => item.toJson()).toList(),
    };
  }
}

// Vehicle class
class Vehicle {
  final int? id;
  final String? name;
  final String? logo;
  final String? createdAt;
  final String? updatedAt;

  Vehicle({
    this.id,
    this.name,
    this.logo,
    this.createdAt,
    this.updatedAt,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    try {
      return Vehicle(
        id: json['id'],
        name: json['name'],
        logo: json['logo'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
      );
    } catch (e) {
      debugPrint('❌ Error parsing Vehicle: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// VehicleImage class
class VehicleImage {
  final int? id;
  final int? driverId;
  final int? driverVehicleId;
  final String? vehicleImage;
  final String? createdAt;
  final String? updatedAt;

  VehicleImage({
    this.id,
    this.driverId,
    this.driverVehicleId,
    this.vehicleImage,
    this.createdAt,
    this.updatedAt,
  });

  factory VehicleImage.fromJson(Map<String, dynamic> json) {
    try {
      return VehicleImage(
        id: json['id'],
        driverId: json['driver_id'],
        driverVehicleId: json['driver_vehicle_id'],
        vehicleImage: json['vehicle_image'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
      );
    } catch (e) {
      debugPrint('❌ Error parsing VehicleImage: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'driver_vehicle_id': driverVehicleId,
      'vehicle_image': vehicleImage,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// Top-level response class
class DriverProfileResponse {
  final int? statusCode;
  final String? message;
  final DriverProfile? data;

  DriverProfileResponse({
    this.statusCode,
    this.message,
    this.data,
  });

  factory DriverProfileResponse.fromJson(Map<String, dynamic> json) {
    try {
      return DriverProfileResponse(
        statusCode: json['status_code'],
        message: json['message'],
        data: json['data'] != null 
            ? DriverProfile.fromJson(json['data']) 
            : null,
      );
    } catch (e) {
      debugPrint('❌ Error parsing DriverProfileResponse: $e');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'status_code': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }
}