// To parse this JSON data, do
//
//     final newOrderModel = newOrderModelFromJson(jsonString);

import 'dart:convert';

class NewOrderModel {
  int? statusCode;
  String? message;
  List<NewOrder>? data;

  NewOrderModel({
    this.statusCode,
    this.message,
    this.data,
  });

  factory NewOrderModel.fromJson(Map<String, dynamic> json) => NewOrderModel(
        statusCode: json["status_code"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<NewOrder>.from(
                json["data"]!.map((x) => NewOrder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status_code": statusCode,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class NewOrder {
  int? id;
  int? userId;
  int? driverId;
  int? vehicleId;
  String? pickupAddress;
  String? pickupLat;
  String? pickupLong;
  String? pickupContactPhone;
  String? pickupNotes;
  String? deliveryAddress;
  String? deliveryLat;
  String? deliveryLong;
  String? deliveryContactPhone;
  String? deliveryNotes;
  String? instruction;
  num? subTotal;
  num? total;
  num? serviceFee;
  String? scheduledAt;
  String? assignedAt;
  String? pickedAt;
  String? deliveredAt;
  String? canceledAt;
  String? completedAt;
  num? qty; // ✅ int? → num? (API may return double)
  num? weight; // ✅ int? → num? (API may return double)
  String? status;
  String? transactionId;
  String? paymentStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? pickupPerson;
  String? deliveryPerson;
  String? deliveryTime;
  String? deliveryDistance;
  double? distance;
  String? durationText;
  double? driverAmount;
  Vehicle? vehicle;
  CategoryModel? categoryModel;

  List<OrderImage>? images;
  Payment? payment;

  NewOrder({
    this.id,
    this.userId,
    this.categoryModel,
    this.driverId,
    this.vehicleId,
    this.pickupAddress,
    this.pickupLat,
    this.pickupLong,
    this.driverAmount,
    this.pickupContactPhone,
    this.pickupNotes,
    this.deliveryAddress,
    this.deliveryLat,
    this.deliveryLong,
    this.deliveryContactPhone,
    this.deliveryNotes,
    this.instruction,
    this.subTotal,
    this.total,
    this.serviceFee,
    this.scheduledAt,
    this.assignedAt,
    this.pickedAt,
    this.deliveredAt,
    this.canceledAt,
    this.completedAt,
    this.qty,
    this.weight,
    this.status,
    this.transactionId,
    this.paymentStatus,
    this.createdAt,
    this.updatedAt,
    this.pickupPerson,
    this.deliveryPerson,
    this.deliveryTime,
    this.deliveryDistance,
    this.distance,
    this.durationText,
    this.vehicle,
    this.images,
    this.payment,
  });

  factory NewOrder.fromJson(Map<String, dynamic> json) => NewOrder(
        id: json["id"],
        userId: json["user_id"],
        driverId: json["driver_id"],
        vehicleId: json["vehicle_id"],
        categoryModel: json["category"] == null
            ? null
            : CategoryModel.fromJson(json["category"]),
        pickupAddress: json["pickup_address"],
        pickupLat: json["pickup_lat"],
        pickupLong: json["pickup_long"],
        pickupContactPhone: json["pickup_contact_phone"],
        pickupNotes: json["pickup_notes"],
        deliveryAddress: json["delivery_address"],
        deliveryLat: json["delivery_lat"],
        deliveryLong: json["delivery_long"],
        deliveryContactPhone: json["delivery_contact_phone"],
        deliveryNotes: json["delivery_notes"],
        instruction: json["instruction"],
        subTotal: json["sub_total"],
        total: json["total"],
        serviceFee: json["service_fee"],
        scheduledAt: json["scheduled_at"],
        assignedAt: json["assigned_at"],
        pickedAt: json["picked_at"],
        deliveredAt: json["delivered_at"],
        canceledAt: json["canceled_at"],
        completedAt: json["completed_at"],
        qty: json["qty"], // ✅ num? hai — int/double dono chalega
        weight: json["weight"], // ✅ num? hai — int/double dono chalega
        status: json["status"],
        transactionId: json["transaction_id"],
        paymentStatus: json["payment_status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        pickupPerson: json["pickup_person"],
        deliveryPerson: json["delivery_person"],
        deliveryTime: json["delivery_time"],
        deliveryDistance: json["delivery_distance"],
        distance: json["distance"] != null
            ? (json["distance"] as num).toDouble()
            : null, // ✅ safe cast via num
        driverAmount: json["driver_amount"] != null
            ? (json["driver_amount"] as num).toDouble()
            : null, // ✅ safe cast via num
        durationText: json["duration_text"],
        vehicle:
            json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
        images: json["images"] == null
            ? null
            : List<OrderImage>.from(
                json["images"].map((x) => OrderImage.fromJson(x))),
        payment:
            json["payment"] == null ? null : Payment.fromJson(json["payment"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "driver_id": driverId,
        "vehicle_id": vehicleId,
        "pickup_address": pickupAddress,
        "pickup_lat": pickupLat,
        "pickup_long": pickupLong,
        "pickup_contact_phone": pickupContactPhone,
        "pickup_notes": pickupNotes,
        "delivery_address": deliveryAddress,
        "delivery_lat": deliveryLat,
        "delivery_long": deliveryLong,
        "delivery_contact_phone": deliveryContactPhone,
        "delivery_notes": deliveryNotes,
        "instruction": instruction,
        "sub_total": subTotal,
        "total": total,
        "service_fee": serviceFee,
        "scheduled_at": scheduledAt,
        "assigned_at": assignedAt,
        "picked_at": pickedAt,
        "delivered_at": deliveredAt,
        "canceled_at": canceledAt,
        "completed_at": completedAt,
        "qty": qty,
        "weight": weight,
        "status": status,
        "transaction_id": transactionId,
        "payment_status": paymentStatus,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "pickup_person": pickupPerson,
        "delivery_person": deliveryPerson,
        "delivery_time": deliveryTime,
        "delivery_distance": deliveryDistance,
        "distance": distance,
        "duration_text": durationText,
        "vehicle": vehicle?.toJson(),
        "images": images == null
            ? null
            : List<dynamic>.from(images!.map((x) => x.toJson())),
        "payment": payment?.toJson(),
      };
}

class CategoryModel {
  final int id;
  final String name;
  final String image;
  final String description;
  final String createdAt;
  final String updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class Payment {
  int? id;
  int? paymentableId;
  String? paymentableType;
  num? subTotal;
  num? deliveryCharges;
  num? discount;
  num? adminCommission;
  double? driverAmount;
  num? driverTransactionFee;
  num? total;
  num? driverEarning;
  num? driverTip;
  String? paymentMode;
  String? paymentStatus;
  num? payoutAmount;
  String? providerId;
  String? transactionId;
  String? status;
  String? driverPayment;
  String? driverTransactionId;
  String? service;
  num? tax;
  DateTime? createdAt;
  DateTime? updatedAt;

  Payment({
    this.id,
    this.paymentableId,
    this.paymentableType,
    this.subTotal,
    this.deliveryCharges,
    this.discount,
    this.adminCommission,
    this.driverAmount,
    this.driverTransactionFee,
    this.total,
    this.driverEarning,
    this.driverTip,
    this.paymentMode,
    this.paymentStatus,
    this.payoutAmount,
    this.providerId,
    this.transactionId,
    this.status,
    this.driverPayment,
    this.driverTransactionId,
    this.service,
    this.tax,
    this.createdAt,
    this.updatedAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json["id"],
        paymentableId: json["paymentable_id"],
        paymentableType: json["paymentable_type"],
        subTotal: json["sub_total"],
        deliveryCharges: json["delivery_charges"],
        discount: json["discount"],
        adminCommission: json["admin_commission"],
        driverAmount: json["driver_amount"] != null
            ? (json["driver_amount"] as num).toDouble()
            : null, // ✅ safe cast
        driverTransactionFee: json["driver_transaction_fee"],
        total: json["total"],
        driverEarning: json["driver_earning"],
        driverTip: json["driver_tip"],
        paymentMode: json["payment_mode"],
        paymentStatus: json["payment_status"],
        payoutAmount: json["payout_amount"],
        providerId: json["provider_id"],
        transactionId: json["transaction_id"],
        status: json["status"],
        driverPayment: json["driver_payment"],
        driverTransactionId: json["driver_transaction_id"],
        service: json["service"],
        tax: json["tax"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "paymentable_id": paymentableId,
        "paymentable_type": paymentableType,
        "sub_total": subTotal,
        "delivery_charges": deliveryCharges,
        "discount": discount,
        "admin_commission": adminCommission,
        "driver_amount": driverAmount,
        "driver_transaction_fee": driverTransactionFee,
        "total": total,
        "driver_earning": driverEarning,
        "driver_tip": driverTip,
        "payment_mode": paymentMode,
        "payment_status": paymentStatus,
        "payout_amount": payoutAmount,
        "provider_id": providerId,
        "transaction_id": transactionId,
        "status": status,
        "driver_payment": driverPayment,
        "driver_transaction_id": driverTransactionId,
        "service": service,
        "tax": tax,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Vehicle {
  int? id;
  String? name;
  String? logo;
  DateTime? createdAt;
  DateTime? updatedAt;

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
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "logo": logo,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class OrderImage {
  int? id;
  int? orderId;
  String? image;
  DateTime? createdAt;
  DateTime? updatedAt;

  OrderImage({
    this.id,
    this.orderId,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  factory OrderImage.fromJson(Map<String, dynamic> json) => OrderImage(
        id: json["id"],
        orderId: json["order_id"],
        image: json["image"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "image": image,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class OrderDetail {
  int? id;
  int? orderId;
  int? userId;
  int? productId;
  num? price; // ✅ int? → num? (MAIN FIX — line 160 wala error yahan tha)
  num? quantity; // ✅ int? → num? (same issue possible)

  DateTime? createdAt;
  DateTime? updatedAt;
  List<OrderAddOn>? orderAddOns;
  Product? product;

  OrderDetail({
    this.id,
    this.orderId,
    this.userId,
    this.productId,
    this.price,
    this.quantity,
    this.createdAt,
    this.updatedAt,
    this.orderAddOns,
    this.product,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
        id: json["id"],
        orderId: json["order_id"],
        userId: json["user_id"],
        productId: json["product_id"],
        price: json["price"], // ✅ num? hai — int/double dono safe
        quantity: json["quantity"], // ✅ num? hai — int/double dono safe
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        orderAddOns: json["order_add_ons"] == null
            ? []
            : List<OrderAddOn>.from(
                json["order_add_ons"]!.map((x) => OrderAddOn.fromJson(x))),
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "user_id": userId,
        "product_id": productId,
        "price": price,
        "quantity": quantity,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "order_add_ons": orderAddOns == null
            ? []
            : List<dynamic>.from(orderAddOns!.map((x) => x.toJson())),
        "product": product?.toJson(),
      };
}

class OrderAddOn {
  int? id;
  int? orderDetailId;
  int? addonId;
  DateTime? createdAt;
  DateTime? updatedAt;
  Addon? addon;

  OrderAddOn({
    this.id,
    this.orderDetailId,
    this.addonId,
    this.createdAt,
    this.updatedAt,
    this.addon,
  });

  factory OrderAddOn.fromJson(Map<String, dynamic> json) => OrderAddOn(
        id: json["id"],
        orderDetailId: json["order_detail_id"],
        addonId: json["addon_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        addon: json["addon"] == null ? null : Addon.fromJson(json["addon"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_detail_id": orderDetailId,
        "addon_id": addonId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "addon": addon?.toJson(),
      };
}

class Addon {
  int? id;
  String? name;
  int? addOnTitleId;
  int? productId;
  bool? isRequired;
  num? price; // ✅ dynamic → num? (type-safe rakha)
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic addOnTitle;

  Addon({
    this.id,
    this.name,
    this.addOnTitleId,
    this.productId,
    this.isRequired,
    this.price,
    this.createdAt,
    this.updatedAt,
    this.addOnTitle,
  });

  factory Addon.fromJson(Map<String, dynamic> json) => Addon(
        id: json["id"],
        name: json["name"],
        addOnTitleId: json["add_on_title_id"],
        productId: json["product_id"],
        isRequired: json["is_required"],
        price: json["price"], // ✅ num? — safe for int or double
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        addOnTitle: json["add_on_title"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "add_on_title_id": addOnTitleId,
        "product_id": productId,
        "is_required": isRequired,
        "price": price,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "add_on_title": addOnTitle,
      };
}

class Product {
  int? id;
  int? categoryId;
  int? restaurantId;
  String? name;
  String? image;
  bool? status;
  num? price; // ✅ int? → num?
  dynamic size;
  num? discountPrice; // ✅ int? → num?
  String? description;
  bool? featured;
  bool? isFixed;
  DateTime? createdAt;
  DateTime? updatedAt;

  Product({
    this.id,
    this.categoryId,
    this.restaurantId,
    this.name,
    this.image,
    this.status,
    this.price,
    this.size,
    this.discountPrice,
    this.description,
    this.featured,
    this.isFixed,
    this.createdAt,
    this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        categoryId: json["category_id"],
        restaurantId: json["restaurant_id"],
        name: json["name"],
        image: json["image"],
        status: json["status"],
        price: json["price"], // ✅ num? hai
        size: json["size"],
        discountPrice: json["discount_price"], // ✅ num? hai
        description: json["description"],
        featured: json["featured"],
        isFixed: json["isFixed"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "category_id": categoryId,
        "restaurant_id": restaurantId,
        "name": name,
        "image": image,
        "status": status,
        "price": price,
        "size": size,
        "discount_price": discountPrice,
        "description": description,
        "featured": featured,
        "isFixed": isFixed,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Restaurant {
  int? id;
  int? userId;
  int? storeCategoryId;
  String? name;
  String? userName;
  String? slug;
  String? logo;
  String? coverImage;
  String? services;
  String? serviceType;
  num? deliveryCharges; // ✅ dynamic → num?
  String? city;
  num? tax; // ✅ dynamic → num?
  String? address;
  double? latitude;
  double? longitude;
  String? phone;
  String? description;
  num? adminCommission; // ✅ dynamic → num?
  num? deliveryFee; // ✅ int? → num?
  String? deliveryTime;
  bool? approved;
  bool? featured;
  DateTime? createdAt;
  DateTime? updatedAt;

  Restaurant({
    this.id,
    this.userId,
    this.storeCategoryId,
    this.name,
    this.userName,
    this.slug,
    this.logo,
    this.coverImage,
    this.services,
    this.serviceType,
    this.deliveryCharges,
    this.city,
    this.tax,
    this.address,
    this.latitude,
    this.longitude,
    this.phone,
    this.description,
    this.adminCommission,
    this.deliveryFee,
    this.deliveryTime,
    this.approved,
    this.featured,
    this.createdAt,
    this.updatedAt,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        id: json["id"],
        userId: json["user_id"],
        storeCategoryId: json["store_category_id"],
        name: json["name"],
        userName: json["user_name"],
        slug: json["slug"],
        logo: json["logo"],
        coverImage: json["cover_image"],
        services: json["services"],
        serviceType: json["service_type"],
        deliveryCharges: json["delivery_charges"], // ✅ num? hai
        city: json["city"],
        tax: json["tax"], // ✅ num? hai
        address: json["address"],
        latitude: json["latitude"] != null
            ? (json["latitude"] as num).toDouble()
            : null, // ✅ safe cast
        longitude: json["longitude"] != null
            ? (json["longitude"] as num).toDouble()
            : null, // ✅ safe cast
        phone: json["phone"],
        description: json["description"],
        adminCommission: json["admin_commission"], // ✅ num? hai
        deliveryFee: json["delivery_fee"], // ✅ num? hai
        deliveryTime: json["delivery_time"],
        approved: json["approved"],
        featured: json["featured"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "store_category_id": storeCategoryId,
        "name": name,
        "user_name": userName,
        "slug": slug,
        "logo": logo,
        "cover_image": coverImage,
        "services": services,
        "service_type": serviceType,
        "delivery_charges": deliveryCharges,
        "city": city,
        "tax": tax,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
        "phone": phone,
        "description": description,
        "admin_commission": adminCommission,
        "delivery_fee": deliveryFee,
        "delivery_time": deliveryTime,
        "approved": approved,
        "featured": featured,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
