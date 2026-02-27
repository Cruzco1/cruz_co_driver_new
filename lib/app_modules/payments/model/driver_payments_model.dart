// To parse this JSON data, do
//
//     final driverPayments = driverPaymentsFromJson(jsonString);

import 'dart:convert';

import '../../dashboard/view/order/model/user_order_model.dart';

DriverPayments driverPaymentsFromJson(String str) =>
    DriverPayments.fromJson(json.decode(str));

String driverPaymentsToJson(DriverPayments data) => json.encode(data.toJson());

class DriverPayments {
  int status;
  List<FoodOrder> foodOrders;
  double sum;

  DriverPayments({
    required this.status,
    required this.foodOrders,
    required this.sum,
  });

  factory DriverPayments.fromJson(Map<String, dynamic> json) => DriverPayments(
        status: json["status"],
        foodOrders: List<FoodOrder>.from(
            json["food_orders"].map((x) => FoodOrder.fromJson(x))),
        sum: json["sum"].toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "food_orders": List<dynamic>.from(foodOrders.map((x) => x.toJson())),
        "sum": sum,
      };
}

class FoodOrder {
  int id;
  int userId;
  int restaurantId;
  int driverId;
  int offerDiscount;
  int tax;
  int deliveryCharges;
  int subTotal;
  int total;
  int serviceFee;
  String orderType;
  String driverTip;
  dynamic instructions;
  String status;
  String image;
  String deliverImage;
  String deliveryAddress;
  DateTime scheduledDate;
  String dLat;
  String dLng;
  String orderedTime;
  dynamic preparingTime;
  String deliveredTime;
  dynamic nonce;
  DateTime createdAt;
  DateTime updatedAt;
  String driverEarning;
  dynamic estDeliveryTime;
  dynamic assignedAt;
  DateTime pickedupAt;
  DateTime deliveredAt;
  dynamic acceptedAt;
  dynamic droppedOffAt;
  dynamic cancelledAt;
  List<OrderDetails> orderDetails;
  Payment payment;
  Restaurant restaurant;
  User user;

  FoodOrder({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.driverId,
    required this.offerDiscount,
    required this.tax,
    required this.deliveryCharges,
    required this.subTotal,
    required this.total,
    required this.serviceFee,
    required this.orderType,
    required this.driverTip,
    required this.instructions,
    required this.status,
    required this.image,
    required this.deliverImage,
    required this.deliveryAddress,
    required this.scheduledDate,
    required this.dLat,
    required this.dLng,
    required this.orderedTime,
    required this.preparingTime,
    required this.deliveredTime,
    required this.nonce,
    required this.createdAt,
    required this.updatedAt,
    required this.driverEarning,
    required this.estDeliveryTime,
    required this.assignedAt,
    required this.pickedupAt,
    required this.deliveredAt,
    required this.acceptedAt,
    required this.droppedOffAt,
    required this.cancelledAt,
    required this.orderDetails,
    required this.payment,
    required this.restaurant,
    required this.user,
  });

  factory FoodOrder.fromJson(Map<String, dynamic> json) => FoodOrder(
        id: json["id"],
        userId: json["user_id"],
        restaurantId: json["restaurant_id"],
        driverId: json["driver_id"],
        offerDiscount: json["offer_discount"],
        tax: json["tax"],
        deliveryCharges: json["delivery_charges"],
        subTotal: json["sub_total"],
        total: json["total"],
        serviceFee: json["service_fee"],
        orderType: json["order_type"],
        driverTip: json["driver_tip"].toString(),
        instructions: json["instructions"],
        status: json["status"],
        image: json["image"],
        deliverImage: json["deliver_image"] ?? "",
        deliveryAddress: json["delivery_address"],
        scheduledDate: DateTime.parse(json["scheduled_date"]),
        dLat: json["d_lat"],
        dLng: json["d_lng"],
        orderedTime: json["ordered_time"],
        preparingTime: json["preparing_time"],
        deliveredTime: json["delivered_time"],
        nonce: json["nonce"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        driverEarning: json["driver_earning"].toString(),
        estDeliveryTime: json["est_delivery_time"],
        assignedAt: json["assigned_at"],
        pickedupAt: json["pickedup_at"] == null
            ? DateTime.now()
            : DateTime.parse(json["pickedup_at"]),
        deliveredAt: json["delivered_at"] == null
            ? DateTime.now()
            : DateTime.parse(json["delivered_at"]),
        acceptedAt: json["accepted_at"],
        droppedOffAt: json["dropped_off_at"],
        cancelledAt: json["cancelled_at"],
        orderDetails: List<OrderDetails>.from(
            json["order_details"].map((x) => OrderDetails.fromJson(x))),
        payment: Payment.fromJson(json["payment"]),
        restaurant: Restaurant.fromJson(json["restaurant"]),
        user: User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "restaurant_id": restaurantId,
        "driver_id": driverId,
        "offer_discount": offerDiscount,
        "tax": tax,
        "delivery_charges": deliveryCharges,
        "sub_total": subTotal,
        "total": total,
        "service_fee": serviceFee,
        "order_type": orderType,
        "driver_tip": driverTip,
        "instructions": instructions,
        "status": status,
        "image": image,
        "deliver_image": deliverImage,
        "delivery_address": deliveryAddress,
        "scheduled_date": scheduledDate.toIso8601String(),
        "d_lat": dLat,
        "d_lng": dLng,
        "ordered_time": orderedTime,
        "preparing_time": preparingTime,
        "delivered_time": deliveredTime,
        "nonce": nonce,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "driver_earning": driverEarning,
        "est_delivery_time": estDeliveryTime,
        "assigned_at": assignedAt,
        "pickedup_at": pickedupAt.toIso8601String(),
        "delivered_at": deliveredAt.toIso8601String(),
        "accepted_at": acceptedAt,
        "dropped_off_at": droppedOffAt,
        "cancelled_at": cancelledAt,
        "order_details":
            List<dynamic>.from(orderDetails.map((x) => x.toJson())),
        "payment": payment.toJson(),
        "restaurant": restaurant.toJson(),
        "user": user.toJson(),
      };
}

// class OrderDetail {
//   int id;
//   int orderId;
//   int userId;
//   int productId;
//   double price;
//   int quantity;
//   String productInstruction;
//   DateTime createdAt;
//   DateTime updatedAt;
//   List<dynamic> orderAddOns;
//
//   OrderDetail({
//     required this.id,
//     required this.orderId,
//     required this.userId,
//     required this.productId,
//     required this.price,
//     required this.quantity,
//     required this.productInstruction,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.orderAddOns,
//   });
//
//   factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
//         id: json["id"],
//         orderId: json["order_id"],
//         userId: json["user_id"],
//         productId: json["product_id"],
//         price: json["price"].toDouble(),
//         quantity: json["quantity"],
//         productInstruction: json["product_instruction"],
//         createdAt: DateTime.parse(json["created_at"]),
//         updatedAt: DateTime.parse(json["updated_at"]),
//         orderAddOns: List<dynamic>.from(json["order_add_ons"].map((x) => x)),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "order_id": orderId,
//         "user_id": userId,
//         "product_id": productId,
//         "price": price,
//         "quantity": quantity,
//         "product_instruction": productInstruction,
//         "created_at": createdAt.toIso8601String(),
//         "updated_at": updatedAt.toIso8601String(),
//         "order_add_ons": List<dynamic>.from(orderAddOns.map((x) => x)),
//       };
// }

class Payment {
  int id;
  String paymentableId;
  String paymentableType;
  String subTotal;
  String deliveryCharges;
  String discount;
  String adminCommission;
  String total;
  String driverEarning;
  String driverTip;
  String paymentMode;
  String paymentStatus;
  dynamic payoutAmount;
  String providerId;
  dynamic transactionId;
  String status;
  DateTime createdAt;
  DateTime updatedAt;
  double service;
  double tax;

  Payment({
    required this.id,
    required this.paymentableId,
    required this.paymentableType,
    required this.subTotal,
    required this.deliveryCharges,
    required this.discount,
    required this.adminCommission,
    required this.total,
    required this.driverEarning,
    required this.driverTip,
    required this.paymentMode,
    required this.paymentStatus,
    required this.payoutAmount,
    required this.providerId,
    required this.transactionId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.service,
    required this.tax,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json["id"],
        paymentableId: json["paymentable_id"].toString(),
        paymentableType: json["paymentable_type"],
        subTotal: json["sub_total"].toString(),
        deliveryCharges: json["delivery_charges"].toString(),
        discount: json["discount"].toString(),
        adminCommission: json["admin_commission"].toString(),
        total: json["total"].toString(),
        driverEarning: json["driver_earning"].toString(),
        driverTip:
            json["driver_tip"] == null ? '0' : json["driver_tip"].toString(),
        paymentMode: json["payment_mode"],
        paymentStatus: json["payment_status"],
        payoutAmount: json["payout_amount"],
        providerId: json["provider_id"].toString(),
        transactionId: json["transaction_id"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        service: double.parse(json["service"] ?? 0.toString()),
        tax: double.parse(json["tax"] ?? 0.toString()),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "paymentable_id": paymentableId,
        "paymentable_type": paymentableType,
        "sub_total": subTotal,
        "delivery_charges": deliveryCharges,
        "discount": discount,
        "admin_commission": adminCommission,
        "total": total,
        "driver_earning": driverEarning,
        "driver_tip": driverTip,
        "payment_mode": paymentMode,
        "payment_status": paymentStatus,
        "payout_amount": payoutAmount,
        "provider_id": providerId,
        "transaction_id": transactionId,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "service": service,
        "tax": tax,
      };
}

class Restaurant {
  int id;
  int userId;
  String name;
  String userName;
  String slug;
  String email;
  String password;
  String slogan;
  String logo;
  String coverImage;
  String services;
  String serviceType;
  int deliveryCharges;
  String city;
  int tax;
  String address;
  String latitude;
  String longitude;
  String phone;
  String description;
  int minOrder;
  String avgDeliveryTime;
  dynamic avgPickupTime;
  dynamic deliveryRange;
  String polygone;
  int adminCommission;
  int approved;
  String delivery;
  String vouchers;
  String deal;
  int isOpen;
  int featured;
  dynamic keywords;
  String accountName;
  String accountNumber;
  DateTime createdAt;
  DateTime updatedAt;
  String bankName;
  String swiftCode;
  String routing;

  Restaurant({
    required this.id,
    required this.userId,
    required this.name,
    required this.userName,
    required this.slug,
    required this.email,
    required this.password,
    required this.slogan,
    required this.logo,
    required this.coverImage,
    required this.services,
    required this.serviceType,
    required this.deliveryCharges,
    required this.city,
    required this.tax,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.phone,
    required this.description,
    required this.minOrder,
    required this.avgDeliveryTime,
    required this.avgPickupTime,
    required this.deliveryRange,
    required this.polygone,
    required this.adminCommission,
    required this.approved,
    required this.delivery,
    required this.vouchers,
    required this.deal,
    required this.isOpen,
    required this.featured,
    required this.keywords,
    required this.accountName,
    required this.accountNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.bankName,
    required this.swiftCode,
    required this.routing,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        userName: json["user_name"],
        slug: json["slug"],
        email: json["email"],
        password: json["password"],
        slogan: json["slogan"],
        logo: json["logo"],
        coverImage: json["cover_image"],
        services: json["services"],
        serviceType: json["service_type"],
        deliveryCharges: json["delivery_charges"],
        city: json["city"],
        tax: json["tax"],
        address: json["address"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        phone: json["phone"],
        description: json["description"],
        minOrder: json["min_order"],
        avgDeliveryTime: json["avg_delivery_time"],
        avgPickupTime: json["avg_pickup_time"],
        deliveryRange: json["delivery_range"],
        polygone: json["polygone"],
        adminCommission: json["admin_commission"],
        approved: json["approved"],
        delivery: json["delivery"],
        vouchers: json["vouchers"],
        deal: json["deal"],
        isOpen: json["is_open"],
        featured: json["featured"],
        keywords: json["keywords"],
        accountName: json["account_name"],
        accountNumber: json["account_number"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        bankName: json["bank_name"],
        swiftCode: json["swift_code"],
        routing: json["routing"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "user_name": userName,
        "slug": slug,
        "email": email,
        "password": password,
        "slogan": slogan,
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
        "min_order": minOrder,
        "avg_delivery_time": avgDeliveryTime,
        "avg_pickup_time": avgPickupTime,
        "delivery_range": deliveryRange,
        "polygone": polygone,
        "admin_commission": adminCommission,
        "approved": approved,
        "delivery": delivery,
        "vouchers": vouchers,
        "deal": deal,
        "is_open": isOpen,
        "featured": featured,
        "keywords": keywords,
        "account_name": accountName,
        "account_number": accountNumber,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "bank_name": bankName,
        "swift_code": swiftCode,
        "routing": routing,
      };
}

class User {
  int id;
  String firstName;
  String lastName;
  String email;
  String gender;
  String deviceToken;
  String image;
  String phone;
  String socialToken;
  int blocked;
  String type;
  DateTime createdAt;
  DateTime updatedAt;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
    required this.deviceToken,
    required this.image,
    required this.phone,
    required this.socialToken,
    required this.blocked,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        firstName: json["first_name"] ?? '',
        lastName: json["last_name"] ?? '',
        email: json["email"] ?? '',
        gender: json["gender"] ?? '',
        deviceToken: json["device_token"] ?? '',
        image: json["image"] ?? '',
        phone: json["phone"] ?? '',
        socialToken: json["social_token"] ?? '',
        blocked: int.parse((json["blocked"] ?? 0).toString()),
        type: json["type"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "gender": gender,
        "device_token": deviceToken,
        "image": image,
        "phone": phone,
        "social_token": socialToken,
        "blocked": blocked,
        "type": type,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
