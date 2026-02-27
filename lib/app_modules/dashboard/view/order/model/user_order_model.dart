// // To parse this JSON data, do
// //
// //     final userOrdersModel = userOrdersModelFromJson(jsonString);

// import 'dart:convert';

// UserOrdersModel userOrdersModelFromJson(String str) => UserOrdersModel.fromJson(json.decode(str));

// String userOrdersModelToJson(UserOrdersModel data) => json.encode(data.toJson());

// class UserOrdersModel {
//   int? status;
//   List<FoodOrder>? foodOrders;

//   UserOrdersModel({
//     this.status,
//     this.foodOrders,
//   });

//   factory UserOrdersModel.fromJson(Map<String, dynamic> json) => UserOrdersModel(
//     status: json["status"],
//     foodOrders: json["food_orders"] == null ? [] : List<FoodOrder>.from(json["food_orders"]!.map((x) => FoodOrder.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "food_orders": foodOrders == null ? [] : List<dynamic>.from(foodOrders!.map((x) => x.toJson())),
//   };
// }

// class FoodOrder {
//   int? id;
//   int? userId;
//   int? restaurantId;
//   int? driverId;
//   int? offerDiscount;
//   int? tax;
//   int? deliveryCharges;
//   int? subTotal;
//   int? total;
//   int? serviceFee;
//   String? orderType;
//   double? driverTip;
//   String? instructions;
//   String? status;
//   String? image;
//   String? deliverImage;
//   String? deliveryAddress;
//   DateTime? scheduledDate;
//   String? dLat;
//   String? dLng;
//   String? orderedTime;
//   String? extraInstructions;
//   dynamic preparingTime;
//   String? deliveredTime;
//   dynamic nonce;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   String? driverEarning;
//   dynamic estDeliveryTime;
//   dynamic assignedAt;
//   DateTime? pickedupAt;
//   DateTime? deliveredAt;
//   DateTime? acceptedAt;
//   dynamic droppedOffAt;
//   dynamic cancelledAt;
//   DateTime? driverTipTransaction;
//   int? deliveryDistance;
//   List<OrderDetail>? orderDetails;
//   Payment? payment;
//   Restaurant? restaurant;
//   User? user;

//   FoodOrder({
//     this.id,
//     this.userId,
//     this.restaurantId,
//     this.driverId,
//     this.offerDiscount,
//     this.tax,
//     this.deliveryCharges,
//     this.subTotal,
//     this.total,
//     this.serviceFee,
//     this.orderType,
//     this.driverTip,
//     this.instructions,
//     this.status,
//     this.image,
//     this.deliverImage,
//     this.deliveryAddress,
//     this.scheduledDate,
//     this.dLat,
//     this.dLng,
//     this.orderedTime,
//     this.extraInstructions,
//     this.preparingTime,
//     this.deliveredTime,
//     this.nonce,
//     this.createdAt,
//     this.updatedAt,
//     this.driverEarning,
//     this.estDeliveryTime,
//     this.assignedAt,
//     this.pickedupAt,
//     this.deliveredAt,
//     this.acceptedAt,
//     this.droppedOffAt,
//     this.cancelledAt,
//     this.driverTipTransaction,
//     this.deliveryDistance,
//     this.orderDetails,
//     this.payment,
//     this.restaurant,
//     this.user,
//   });

//   factory FoodOrder.fromJson(Map<String, dynamic> json) => FoodOrder(
//     id: json["id"],
//     userId: json["user_id"],
//     restaurantId: json["restaurant_id"],
//     driverId: json["driver_id"],
//     offerDiscount: json["offer_discount"],
//     tax: json["tax"],
//     deliveryCharges: json["delivery_charges"],
//     subTotal: json["sub_total"],
//     total: json["total"],
//     serviceFee: json["service_fee"],
//     orderType: json["order_type"],
//     driverTip: json["driver_tip"]?.toDouble(),
//     instructions: json["instructions"],
//     status: json["status"],
//     image: json["image"],
//     deliverImage: json["deliver_image"],
//     deliveryAddress: json["delivery_address"],
//     scheduledDate: json["scheduled_date"] == null ? null : DateTime.parse(json["scheduled_date"]),
//     dLat: json["d_lat"],
//     dLng: json["d_lng"],
//     orderedTime: json["ordered_time"],
//     extraInstructions: json["extra_instructions"],
//     preparingTime: json["preparing_time"],
//     deliveredTime: json["delivered_time"],
//     nonce: json["nonce"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     driverEarning: json["driver_earning"],
//     estDeliveryTime: json["est_delivery_time"],
//     assignedAt: json["assigned_at"],
//     pickedupAt: json["pickedup_at"] == null ? null : DateTime.parse(json["pickedup_at"]),
//     deliveredAt: json["delivered_at"] == null ? null : DateTime.parse(json["delivered_at"]),
//     acceptedAt: json["accepted_at"] == null ? null : DateTime.parse(json["accepted_at"]),
//     droppedOffAt: json["dropped_off_at"],
//     cancelledAt: json["cancelled_at"],
//     driverTipTransaction: json["driver_tip_transaction"] == null ? null : DateTime.parse(json["driver_tip_transaction"]),
//     deliveryDistance: json["delivery_distance"],
//     orderDetails: json["order_details"] == null ? [] : List<OrderDetail>.from(json["order_details"]!.map((x) => OrderDetail.fromJson(x))),
//     payment: json["payment"] == null ? null : Payment.fromJson(json["payment"]),
//     restaurant: json["restaurant"] == null ? null : Restaurant.fromJson(json["restaurant"]),
//     user: json["user"] == null ? null : User.fromJson(json["user"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "restaurant_id": restaurantId,
//     "driver_id": driverId,
//     "offer_discount": offerDiscount,
//     "tax": tax,
//     "delivery_charges": deliveryCharges,
//     "sub_total": subTotal,
//     "total": total,
//     "service_fee": serviceFee,
//     "order_type": orderType,
//     "driver_tip": driverTip,
//     "instructions": instructions,
//     "status": status,
//     "image": image,
//     "deliver_image": deliverImage,
//     "delivery_address": deliveryAddress,
//     "scheduled_date": scheduledDate?.toIso8601String(),
//     "d_lat": dLat,
//     "d_lng": dLng,
//     "ordered_time": orderedTime,
//     "extra_instructions": extraInstructions,
//     "preparing_time": preparingTime,
//     "delivered_time": deliveredTime,
//     "nonce": nonce,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "driver_earning": driverEarning,
//     "est_delivery_time": estDeliveryTime,
//     "assigned_at": assignedAt,
//     "pickedup_at": pickedupAt?.toIso8601String(),
//     "delivered_at": deliveredAt?.toIso8601String(),
//     "accepted_at": acceptedAt?.toIso8601String(),
//     "dropped_off_at": droppedOffAt,
//     "cancelled_at": cancelledAt,
//     "driver_tip_transaction": driverTipTransaction?.toIso8601String(),
//     "delivery_distance": deliveryDistance,
//     "order_details": orderDetails == null ? [] : List<dynamic>.from(orderDetails!.map((x) => x.toJson())),
//     "payment": payment?.toJson(),
//     "restaurant": restaurant?.toJson(),
//     "user": user?.toJson(),
//   };
// }

// class OrderDetail {
//   int? id;
//   String? orderId;
//   String? userId;
//   String? productId;
//   String? price;
//   String? quantity;
//   String? productInstruction;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   Name? name;
//   List<OrderAddOn>? orderAddOns;

//   OrderDetail({
//     this.id,
//     this.orderId,
//     this.userId,
//     this.productId,
//     this.price,
//     this.quantity,
//     this.productInstruction,
//     this.createdAt,
//     this.updatedAt,
//     this.name,
//     this.orderAddOns,
//   });

//   factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
//     id: json["id"],
//     orderId: json["order_id"],
//     userId: json["user_id"],
//     productId: json["product_id"],
//     price: json["price"],
//     quantity: json["quantity"],
//     productInstruction: json["product_instruction"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     name: json["name"] == null ? null : Name.fromJson(json["name"]),
//     orderAddOns: json["order_add_ons"] == null ? [] : List<OrderAddOn>.from(json["order_add_ons"]!.map((x) => OrderAddOn.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "order_id": orderId,
//     "user_id": userId,
//     "product_id": productId,
//     "price": price,
//     "quantity": quantity,
//     "product_instruction": productInstruction,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "name": name?.toJson(),
//     "order_add_ons": orderAddOns == null ? [] : List<dynamic>.from(orderAddOns!.map((x) => x.toJson())),
//   };
// }

// class Name {
//   String? name;

//   Name({
//     this.name,
//   });

//   factory Name.fromJson(Map<String, dynamic> json) => Name(
//     name: json["name"],
//   );

//   Map<String, dynamic> toJson() => {
//     "name": name,
//   };
// }

// class OrderAddOn {
//   int? id;
//   String? orderDetailId;
//   String? addonId;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   Addon? addon;

//   OrderAddOn({
//     this.id,
//     this.orderDetailId,
//     this.addonId,
//     this.createdAt,
//     this.updatedAt,
//     this.addon,
//   });

//   factory OrderAddOn.fromJson(Map<String, dynamic> json) => OrderAddOn(
//     id: json["id"],
//     orderDetailId: json["order_detail_id"],
//     addonId: json["addon_id"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     addon: json["addon"] == null ? null : Addon.fromJson(json["addon"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "order_detail_id": orderDetailId,
//     "addon_id": addonId,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "addon": addon?.toJson(),
//   };
// }

// class Addon {
//   int? id;
//   String? name;
//   String? addOnTitleId;
//   String? productId;
//   String? isRequired;
//   String? price;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   AddOnTitle? addOnTitle;

//   Addon({
//     this.id,
//     this.name,
//     this.addOnTitleId,
//     this.productId,
//     this.isRequired,
//     this.price,
//     this.createdAt,
//     this.updatedAt,
//     this.addOnTitle,
//   });

//   factory Addon.fromJson(Map<String, dynamic> json) => Addon(
//     id: json["id"],
//     name: json["name"],
//     addOnTitleId: json["add_on_title_id"],
//     productId: json["product_id"],
//     isRequired: json["is_required"],
//     price: json["price"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     addOnTitle: json["add_on_title"] == null ? null : AddOnTitle.fromJson(json["add_on_title"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "add_on_title_id": addOnTitleId,
//     "product_id": productId,
//     "is_required": isRequired,
//     "price": price,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "add_on_title": addOnTitle?.toJson(),
//   };
// }

// class AddOnTitle {
//   int? id;
//   String? title;
//   String? restaurantId;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   AddOnTitle({
//     this.id,
//     this.title,
//     this.restaurantId,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory AddOnTitle.fromJson(Map<String, dynamic> json) => AddOnTitle(
//     id: json["id"],
//     title: json["title"],
//     restaurantId: json["restaurant_id"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "title": title,
//     "restaurant_id": restaurantId,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }

// class Payment {
//   int? id;
//   String? paymentableId;
//   String? paymentableType;
//   String? subTotal;
//   String? deliveryCharges;
//   String? discount;
//   String? adminCommission;
//   String? total;
//   String? driverEarning;
//   String? driverTip;
//   String? paymentMode;
//   String? paymentStatus;
//   dynamic payoutAmount;
//   String? providerId;
//   String? transactionId;
//   String? status;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   String? service;
//   String? tax;

//   Payment({
//     this.id,
//     this.paymentableId,
//     this.paymentableType,
//     this.subTotal,
//     this.deliveryCharges,
//     this.discount,
//     this.adminCommission,
//     this.total,
//     this.driverEarning,
//     this.driverTip,
//     this.paymentMode,
//     this.paymentStatus,
//     this.payoutAmount,
//     this.providerId,
//     this.transactionId,
//     this.status,
//     this.createdAt,
//     this.updatedAt,
//     this.service,
//     this.tax,
//   });

//   factory Payment.fromJson(Map<String, dynamic> json) => Payment(
//     id: json["id"],
//     paymentableId: json["paymentable_id"],
//     paymentableType: json["paymentable_type"],
//     subTotal: json["sub_total"],
//     deliveryCharges: json["delivery_charges"],
//     discount: json["discount"],
//     adminCommission: json["admin_commission"],
//     total: json["total"],
//     driverEarning: json["driver_earning"],
//     driverTip: json["driver_tip"],
//     paymentMode: json["payment_mode"],
//     paymentStatus: json["payment_status"],
//     payoutAmount: json["payout_amount"],
//     providerId: json["provider_id"],
//     transactionId: json["transaction_id"],
//     status: json["status"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     service: json["service"],
//     tax: json["tax"],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "paymentable_id": paymentableId,
//     "paymentable_type": paymentableType,
//     "sub_total": subTotal,
//     "delivery_charges": deliveryCharges,
//     "discount": discount,
//     "admin_commission": adminCommission,
//     "total": total,
//     "driver_earning": driverEarning,
//     "driver_tip": driverTip,
//     "payment_mode": paymentMode,
//     "payment_status": paymentStatus,
//     "payout_amount": payoutAmount,
//     "provider_id": providerId,
//     "transaction_id": transactionId,
//     "status": status,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "service": service,
//     "tax": tax,
//   };
// }

// class Restaurant {
//   int? id;
//   int? userId;
//   String? foodicId;
//   String? name;
//   String? userName;
//   String? slug;
//   String? email;
//   String? password;
//   String? slogan;
//   String? logo;
//   String? coverImage;
//   dynamic services;
//   String? serviceType;
//   int? deliveryCharges;
//   String? city;
//   int? tax;
//   String? address;
//   String? latitude;
//   String? longitude;
//   String? phone;
//   String? description;
//   int? minOrder;
//   String? avgDeliveryTime;
//   dynamic avgPickupTime;
//   dynamic deliveryRange;
//   String? polygone;
//   int? adminCommission;
//   int? approved;
//   String? delivery;
//   String? vouchers;
//   String? deal;
//   int? isOpen;
//   int? featured;
//   dynamic keywords;
//   String? accountName;
//   String? accountNumber;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   dynamic bankName;
//   dynamic swiftCode;
//   dynamic routing;
//   String? subscriptionRequired;
//   String? serviceFee;

//   Restaurant({
//     this.id,
//     this.userId,
//     this.foodicId,
//     this.name,
//     this.userName,
//     this.slug,
//     this.email,
//     this.password,
//     this.slogan,
//     this.logo,
//     this.coverImage,
//     this.services,
//     this.serviceType,
//     this.deliveryCharges,
//     this.city,
//     this.tax,
//     this.address,
//     this.latitude,
//     this.longitude,
//     this.phone,
//     this.description,
//     this.minOrder,
//     this.avgDeliveryTime,
//     this.avgPickupTime,
//     this.deliveryRange,
//     this.polygone,
//     this.adminCommission,
//     this.approved,
//     this.delivery,
//     this.vouchers,
//     this.deal,
//     this.isOpen,
//     this.featured,
//     this.keywords,
//     this.accountName,
//     this.accountNumber,
//     this.createdAt,
//     this.updatedAt,
//     this.bankName,
//     this.swiftCode,
//     this.routing,
//     this.subscriptionRequired,
//     this.serviceFee,
//   });

//   factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
//     id: json["id"],
//     userId: json["user_id"],
//     foodicId: json["foodic_id"],
//     name: json["name"],
//     userName: json["user_name"],
//     slug: json["slug"],
//     email: json["email"],
//     password: json["password"],
//     slogan: json["slogan"],
//     logo: json["logo"],
//     coverImage: json["cover_image"],
//     services: json["services"],
//     serviceType: json["service_type"],
//     deliveryCharges: json["delivery_charges"],
//     city: json["city"],
//     tax: json["tax"],
//     address: json["address"],
//     latitude: json["latitude"],
//     longitude: json["longitude"],
//     phone: json["phone"],
//     description: json["description"],
//     minOrder: json["min_order"],
//     avgDeliveryTime: json["avg_delivery_time"],
//     avgPickupTime: json["avg_pickup_time"],
//     deliveryRange: json["delivery_range"],
//     polygone: json["polygone"],
//     adminCommission: json["admin_commission"],
//     approved: json["approved"],
//     delivery: json["delivery"],
//     vouchers: json["vouchers"],
//     deal: json["deal"],
//     isOpen: json["is_open"],
//     featured: json["featured"],
//     keywords: json["keywords"],
//     accountName: json["account_name"],
//     accountNumber: json["account_number"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     bankName: json["bank_name"],
//     swiftCode: json["swift_code"],
//     routing: json["routing"],
//     subscriptionRequired: json["subscription_required"],
//     serviceFee: json["service_fee"],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "foodic_id": foodicId,
//     "name": name,
//     "user_name": userName,
//     "slug": slug,
//     "email": email,
//     "password": password,
//     "slogan": slogan,
//     "logo": logo,
//     "cover_image": coverImage,
//     "services": services,
//     "service_type": serviceType,
//     "delivery_charges": deliveryCharges,
//     "city": city,
//     "tax": tax,
//     "address": address,
//     "latitude": latitude,
//     "longitude": longitude,
//     "phone": phone,
//     "description": description,
//     "min_order": minOrder,
//     "avg_delivery_time": avgDeliveryTime,
//     "avg_pickup_time": avgPickupTime,
//     "delivery_range": deliveryRange,
//     "polygone": polygone,
//     "admin_commission": adminCommission,
//     "approved": approved,
//     "delivery": delivery,
//     "vouchers": vouchers,
//     "deal": deal,
//     "is_open": isOpen,
//     "featured": featured,
//     "keywords": keywords,
//     "account_name": accountName,
//     "account_number": accountNumber,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "bank_name": bankName,
//     "swift_code": swiftCode,
//     "routing": routing,
//     "subscription_required": subscriptionRequired,
//     "service_fee": serviceFee,
//   };
// }

// class User {
//   int? id;
//   String? firstName;
//   String? lastName;
//   String? email;
//   String? connectAccount;
//   String? gender;
//   String? deviceToken;
//   String? image;
//   String? phone;
//   String? socialToken;
//   String? blocked;
//   String? type;
//   dynamic stripeConnectedAccount;
//   String? stripeCustomerId;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   User({
//     this.id,
//     this.firstName,
//     this.lastName,
//     this.email,
//     this.connectAccount,
//     this.gender,
//     this.deviceToken,
//     this.image,
//     this.phone,
//     this.socialToken,
//     this.blocked,
//     this.type,
//     this.stripeConnectedAccount,
//     this.stripeCustomerId,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory User.fromJson(Map<String, dynamic> json) => User(
//     id: json["id"],
//     firstName: json["first_name"],
//     lastName: json["last_name"],
//     email: json["email"],
//     connectAccount: json["connect_account"],
//     gender: json["gender"],
//     deviceToken: json["device_token"],
//     image: json["image"],
//     phone: json["phone"],
//     socialToken: json["social_token"],
//     blocked: json["blocked"],
//     type: json["type"],
//     stripeConnectedAccount: json["stripe_connected_account"],
//     stripeCustomerId: json["stripe_customer_id"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "first_name": firstName,
//     "last_name": lastName,
//     "email": email,
//     "connect_account": connectAccount,
//     "gender": gender,
//     "device_token": deviceToken,
//     "image": image,
//     "phone": phone,
//     "social_token": socialToken,
//     "blocked": blocked,
//     "type": type,
//     "stripe_connected_account": stripeConnectedAccount,
//     "stripe_customer_id": stripeCustomerId,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }
// // To parse this JSON data, do
// //
// //     final userOrdersModel = userOrdersModelFromJson(jsonString);

// import 'dart:convert';

// UserOrdersModel userOrdersModelFromJson(String str) => UserOrdersModel.fromJson(json.decode(str));

// String userOrdersModelToJson(UserOrdersModel data) => json.encode(data.toJson());

// class UserOrdersModel {
//   int? status;
//   List<FoodOrder>? foodOrders;

//   UserOrdersModel({
//     this.status,
//     this.foodOrders,
//   });

//   factory UserOrdersModel.fromJson(Map<String, dynamic> json) => UserOrdersModel(
//     status: json["status"],
//     foodOrders: json["food_orders"] == null ? [] : List<FoodOrder>.from(json["food_orders"]!.map((x) => FoodOrder.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "food_orders": foodOrders == null ? [] : List<dynamic>.from(foodOrders!.map((x) => x.toJson())),
//   };
// }

// class FoodOrder {
//   int? id;
//   int? userId;
//   int? restaurantId;
//   int? driverId;
//   int? offerDiscount;
//   int? tax;
//   int? deliveryCharges;
//   int? subTotal;
//   int? total;
//   int? serviceFee;
//   String? orderType;
//   double? driverTip;
//   String? instructions;
//   String? status;
//   String? image;
//   String? deliverImage;
//   String? deliveryAddress;
//   DateTime? scheduledDate;
//   String? dLat;
//   String? dLng;
//   String? orderedTime;
//   String? extraInstructions;
//   dynamic preparingTime;
//   String? deliveredTime;
//   dynamic nonce;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   String? driverEarning;
//   dynamic estDeliveryTime;
//   dynamic assignedAt;
//   DateTime? pickedupAt;
//   DateTime? deliveredAt;
//   DateTime? acceptedAt;
//   dynamic droppedOffAt;
//   dynamic cancelledAt;
//   DateTime? driverTipTransaction;
//   int? deliveryDistance;
//   List<OrderDetail>? orderDetails;
//   Payment? payment;
//   Restaurant? restaurant;
//   User? user;

//   FoodOrder({
//     this.id,
//     this.userId,
//     this.restaurantId,
//     this.driverId,
//     this.offerDiscount,
//     this.tax,
//     this.deliveryCharges,
//     this.subTotal,
//     this.total,
//     this.serviceFee,
//     this.orderType,
//     this.driverTip,
//     this.instructions,
//     this.status,
//     this.image,
//     this.deliverImage,
//     this.deliveryAddress,
//     this.scheduledDate,
//     this.dLat,
//     this.dLng,
//     this.orderedTime,
//     this.extraInstructions,
//     this.preparingTime,
//     this.deliveredTime,
//     this.nonce,
//     this.createdAt,
//     this.updatedAt,
//     this.driverEarning,
//     this.estDeliveryTime,
//     this.assignedAt,
//     this.pickedupAt,
//     this.deliveredAt,
//     this.acceptedAt,
//     this.droppedOffAt,
//     this.cancelledAt,
//     this.driverTipTransaction,
//     this.deliveryDistance,
//     this.orderDetails,
//     this.payment,
//     this.restaurant,
//     this.user,
//   });

//   factory FoodOrder.fromJson(Map<String, dynamic> json) => FoodOrder(
//     id: json["id"],
//     userId: json["user_id"],
//     restaurantId: json["restaurant_id"],
//     driverId: json["driver_id"],
//     offerDiscount: json["offer_discount"],
//     tax: json["tax"],
//     deliveryCharges: json["delivery_charges"],
//     subTotal: json["sub_total"],
//     total: json["total"],
//     serviceFee: json["service_fee"],
//     orderType: json["order_type"],
//     driverTip: json["driver_tip"]?.toDouble(),
//     instructions: json["instructions"],
//     status: json["status"],
//     image: json["image"],
//     deliverImage: json["deliver_image"],
//     deliveryAddress: json["delivery_address"],
//     scheduledDate: json["scheduled_date"] == null ? null : DateTime.parse(json["scheduled_date"]),
//     dLat: json["d_lat"],
//     dLng: json["d_lng"],
//     orderedTime: json["ordered_time"],
//     extraInstructions: json["extra_instructions"],
//     preparingTime: json["preparing_time"],
//     deliveredTime: json["delivered_time"],
//     nonce: json["nonce"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     driverEarning: json["driver_earning"],
//     estDeliveryTime: json["est_delivery_time"],
//     assignedAt: json["assigned_at"],
//     pickedupAt: json["pickedup_at"] == null ? null : DateTime.parse(json["pickedup_at"]),
//     deliveredAt: json["delivered_at"] == null ? null : DateTime.parse(json["delivered_at"]),
//     acceptedAt: json["accepted_at"] == null ? null : DateTime.parse(json["accepted_at"]),
//     droppedOffAt: json["dropped_off_at"],
//     cancelledAt: json["cancelled_at"],
//     driverTipTransaction: json["driver_tip_transaction"] == null ? null : DateTime.parse(json["driver_tip_transaction"]),
//     deliveryDistance: json["delivery_distance"],
//     orderDetails: json["order_details"] == null ? [] : List<OrderDetail>.from(json["order_details"]!.map((x) => OrderDetail.fromJson(x))),
//     payment: json["payment"] == null ? null : Payment.fromJson(json["payment"]),
//     restaurant: json["restaurant"] == null ? null : Restaurant.fromJson(json["restaurant"]),
//     user: json["user"] == null ? null : User.fromJson(json["user"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "restaurant_id": restaurantId,
//     "driver_id": driverId,
//     "offer_discount": offerDiscount,
//     "tax": tax,
//     "delivery_charges": deliveryCharges,
//     "sub_total": subTotal,
//     "total": total,
//     "service_fee": serviceFee,
//     "order_type": orderType,
//     "driver_tip": driverTip,
//     "instructions": instructions,
//     "status": status,
//     "image": image,
//     "deliver_image": deliverImage,
//     "delivery_address": deliveryAddress,
//     "scheduled_date": scheduledDate?.toIso8601String(),
//     "d_lat": dLat,
//     "d_lng": dLng,
//     "ordered_time": orderedTime,
//     "extra_instructions": extraInstructions,
//     "preparing_time": preparingTime,
//     "delivered_time": deliveredTime,
//     "nonce": nonce,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "driver_earning": driverEarning,
//     "est_delivery_time": estDeliveryTime,
//     "assigned_at": assignedAt,
//     "pickedup_at": pickedupAt?.toIso8601String(),
//     "delivered_at": deliveredAt?.toIso8601String(),
//     "accepted_at": acceptedAt?.toIso8601String(),
//     "dropped_off_at": droppedOffAt,
//     "cancelled_at": cancelledAt,
//     "driver_tip_transaction": driverTipTransaction?.toIso8601String(),
//     "delivery_distance": deliveryDistance,
//     "order_details": orderDetails == null ? [] : List<dynamic>.from(orderDetails!.map((x) => x.toJson())),
//     "payment": payment?.toJson(),
//     "restaurant": restaurant?.toJson(),
//     "user": user?.toJson(),
//   };
// }

// class OrderDetail {
//   int? id;
//   String? orderId;
//   String? userId;
//   String? productId;
//   String? price;
//   String? quantity;
//   String? productInstruction;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   Name? name;
//   List<OrderAddOn>? orderAddOns;

//   OrderDetail({
//     this.id,
//     this.orderId,
//     this.userId,
//     this.productId,
//     this.price,
//     this.quantity,
//     this.productInstruction,
//     this.createdAt,
//     this.updatedAt,
//     this.name,
//     this.orderAddOns,
//   });

//   factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
//     id: json["id"],
//     orderId: json["order_id"],
//     userId: json["user_id"],
//     productId: json["product_id"],
//     price: json["price"],
//     quantity: json["quantity"],
//     productInstruction: json["product_instruction"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     name: json["name"] == null ? null : Name.fromJson(json["name"]),
//     orderAddOns: json["order_add_ons"] == null ? [] : List<OrderAddOn>.from(json["order_add_ons"]!.map((x) => OrderAddOn.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "order_id": orderId,
//     "user_id": userId,
//     "product_id": productId,
//     "price": price,
//     "quantity": quantity,
//     "product_instruction": productInstruction,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "name": name?.toJson(),
//     "order_add_ons": orderAddOns == null ? [] : List<dynamic>.from(orderAddOns!.map((x) => x.toJson())),
//   };
// }

// class Name {
//   String? name;

//   Name({
//     this.name,
//   });

//   factory Name.fromJson(Map<String, dynamic> json) => Name(
//     name: json["name"],
//   );

//   Map<String, dynamic> toJson() => {
//     "name": name,
//   };
// }

// class OrderAddOn {
//   int? id;
//   String? orderDetailId;
//   String? addonId;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   Addon? addon;

//   OrderAddOn({
//     this.id,
//     this.orderDetailId,
//     this.addonId,
//     this.createdAt,
//     this.updatedAt,
//     this.addon,
//   });

//   factory OrderAddOn.fromJson(Map<String, dynamic> json) => OrderAddOn(
//     id: json["id"],
//     orderDetailId: json["order_detail_id"],
//     addonId: json["addon_id"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     addon: json["addon"] == null ? null : Addon.fromJson(json["addon"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "order_detail_id": orderDetailId,
//     "addon_id": addonId,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "addon": addon?.toJson(),
//   };
// }

// class Addon {
//   int? id;
//   String? name;
//   String? addOnTitleId;
//   String? productId;
//   String? isRequired;
//   String? price;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   AddOnTitle? addOnTitle;

//   Addon({
//     this.id,
//     this.name,
//     this.addOnTitleId,
//     this.productId,
//     this.isRequired,
//     this.price,
//     this.createdAt,
//     this.updatedAt,
//     this.addOnTitle,
//   });

//   factory Addon.fromJson(Map<String, dynamic> json) => Addon(
//     id: json["id"],
//     name: json["name"],
//     addOnTitleId: json["add_on_title_id"],
//     productId: json["product_id"],
//     isRequired: json["is_required"],
//     price: json["price"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     addOnTitle: json["add_on_title"] == null ? null : AddOnTitle.fromJson(json["add_on_title"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "add_on_title_id": addOnTitleId,
//     "product_id": productId,
//     "is_required": isRequired,
//     "price": price,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "add_on_title": addOnTitle?.toJson(),
//   };
// }

// class AddOnTitle {
//   int? id;
//   String? title;
//   String? restaurantId;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   AddOnTitle({
//     this.id,
//     this.title,
//     this.restaurantId,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory AddOnTitle.fromJson(Map<String, dynamic> json) => AddOnTitle(
//     id: json["id"],
//     title: json["title"],
//     restaurantId: json["restaurant_id"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "title": title,
//     "restaurant_id": restaurantId,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }

// class Payment {
//   int? id;
//   String? paymentableId;
//   String? paymentableType;
//   String? subTotal;
//   String? deliveryCharges;
//   String? discount;
//   String? adminCommission;
//   String? total;
//   String? driverEarning;
//   String? driverTip;
//   String? paymentMode;
//   String? paymentStatus;
//   dynamic payoutAmount;
//   String? providerId;
//   String? transactionId;
//   String? status;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   String? service;
//   String? tax;

//   Payment({
//     this.id,
//     this.paymentableId,
//     this.paymentableType,
//     this.subTotal,
//     this.deliveryCharges,
//     this.discount,
//     this.adminCommission,
//     this.total,
//     this.driverEarning,
//     this.driverTip,
//     this.paymentMode,
//     this.paymentStatus,
//     this.payoutAmount,
//     this.providerId,
//     this.transactionId,
//     this.status,
//     this.createdAt,
//     this.updatedAt,
//     this.service,
//     this.tax,
//   });

//   factory Payment.fromJson(Map<String, dynamic> json) => Payment(
//     id: json["id"],
//     paymentableId: json["paymentable_id"],
//     paymentableType: json["paymentable_type"],
//     subTotal: json["sub_total"],
//     deliveryCharges: json["delivery_charges"],
//     discount: json["discount"],
//     adminCommission: json["admin_commission"],
//     total: json["total"],
//     driverEarning: json["driver_earning"],
//     driverTip: json["driver_tip"],
//     paymentMode: json["payment_mode"],
//     paymentStatus: json["payment_status"],
//     payoutAmount: json["payout_amount"],
//     providerId: json["provider_id"],
//     transactionId: json["transaction_id"],
//     status: json["status"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     service: json["service"],
//     tax: json["tax"],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "paymentable_id": paymentableId,
//     "paymentable_type": paymentableType,
//     "sub_total": subTotal,
//     "delivery_charges": deliveryCharges,
//     "discount": discount,
//     "admin_commission": adminCommission,
//     "total": total,
//     "driver_earning": driverEarning,
//     "driver_tip": driverTip,
//     "payment_mode": paymentMode,
//     "payment_status": paymentStatus,
//     "payout_amount": payoutAmount,
//     "provider_id": providerId,
//     "transaction_id": transactionId,
//     "status": status,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "service": service,
//     "tax": tax,
//   };
// }

// class Restaurant {
//   int? id;
//   int? userId;
//   String? foodicId;
//   String? name;
//   String? userName;
//   String? slug;
//   String? email;
//   String? password;
//   String? slogan;
//   String? logo;
//   String? coverImage;
//   dynamic services;
//   String? serviceType;
//   int? deliveryCharges;
//   String? city;
//   int? tax;
//   String? address;
//   String? latitude;
//   String? longitude;
//   String? phone;
//   String? description;
//   int? minOrder;
//   String? avgDeliveryTime;
//   dynamic avgPickupTime;
//   dynamic deliveryRange;
//   String? polygone;
//   int? adminCommission;
//   int? approved;
//   String? delivery;
//   String? vouchers;
//   String? deal;
//   int? isOpen;
//   int? featured;
//   dynamic keywords;
//   String? accountName;
//   String? accountNumber;
//   DateTime? createdAt;
//   DateTime? updatedAt;
//   dynamic bankName;
//   dynamic swiftCode;
//   dynamic routing;
//   String? subscriptionRequired;
//   String? serviceFee;

//   Restaurant({
//     this.id,
//     this.userId,
//     this.foodicId,
//     this.name,
//     this.userName,
//     this.slug,
//     this.email,
//     this.password,
//     this.slogan,
//     this.logo,
//     this.coverImage,
//     this.services,
//     this.serviceType,
//     this.deliveryCharges,
//     this.city,
//     this.tax,
//     this.address,
//     this.latitude,
//     this.longitude,
//     this.phone,
//     this.description,
//     this.minOrder,
//     this.avgDeliveryTime,
//     this.avgPickupTime,
//     this.deliveryRange,
//     this.polygone,
//     this.adminCommission,
//     this.approved,
//     this.delivery,
//     this.vouchers,
//     this.deal,
//     this.isOpen,
//     this.featured,
//     this.keywords,
//     this.accountName,
//     this.accountNumber,
//     this.createdAt,
//     this.updatedAt,
//     this.bankName,
//     this.swiftCode,
//     this.routing,
//     this.subscriptionRequired,
//     this.serviceFee,
//   });

//   factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
//     id: json["id"],
//     userId: json["user_id"],
//     foodicId: json["foodic_id"],
//     name: json["name"],
//     userName: json["user_name"],
//     slug: json["slug"],
//     email: json["email"],
//     password: json["password"],
//     slogan: json["slogan"],
//     logo: json["logo"],
//     coverImage: json["cover_image"],
//     services: json["services"],
//     serviceType: json["service_type"],
//     deliveryCharges: json["delivery_charges"],
//     city: json["city"],
//     tax: json["tax"],
//     address: json["address"],
//     latitude: json["latitude"],
//     longitude: json["longitude"],
//     phone: json["phone"],
//     description: json["description"],
//     minOrder: json["min_order"],
//     avgDeliveryTime: json["avg_delivery_time"],
//     avgPickupTime: json["avg_pickup_time"],
//     deliveryRange: json["delivery_range"],
//     polygone: json["polygone"],
//     adminCommission: json["admin_commission"],
//     approved: json["approved"],
//     delivery: json["delivery"],
//     vouchers: json["vouchers"],
//     deal: json["deal"],
//     isOpen: json["is_open"],
//     featured: json["featured"],
//     keywords: json["keywords"],
//     accountName: json["account_name"],
//     accountNumber: json["account_number"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//     bankName: json["bank_name"],
//     swiftCode: json["swift_code"],
//     routing: json["routing"],
//     subscriptionRequired: json["subscription_required"],
//     serviceFee: json["service_fee"],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "foodic_id": foodicId,
//     "name": name,
//     "user_name": userName,
//     "slug": slug,
//     "email": email,
//     "password": password,
//     "slogan": slogan,
//     "logo": logo,
//     "cover_image": coverImage,
//     "services": services,
//     "service_type": serviceType,
//     "delivery_charges": deliveryCharges,
//     "city": city,
//     "tax": tax,
//     "address": address,
//     "latitude": latitude,
//     "longitude": longitude,
//     "phone": phone,
//     "description": description,
//     "min_order": minOrder,
//     "avg_delivery_time": avgDeliveryTime,
//     "avg_pickup_time": avgPickupTime,
//     "delivery_range": deliveryRange,
//     "polygone": polygone,
//     "admin_commission": adminCommission,
//     "approved": approved,
//     "delivery": delivery,
//     "vouchers": vouchers,
//     "deal": deal,
//     "is_open": isOpen,
//     "featured": featured,
//     "keywords": keywords,
//     "account_name": accountName,
//     "account_number": accountNumber,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//     "bank_name": bankName,
//     "swift_code": swiftCode,
//     "routing": routing,
//     "subscription_required": subscriptionRequired,
//     "service_fee": serviceFee,
//   };
// }

// class User {
//   int? id;
//   String? firstName;
//   String? lastName;
//   String? email;
//   String? connectAccount;
//   String? gender;
//   String? deviceToken;
//   String? image;
//   String? phone;
//   String? socialToken;
//   String? blocked;
//   String? type;
//   dynamic stripeConnectedAccount;
//   String? stripeCustomerId;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   User({
//     this.id,
//     this.firstName,
//     this.lastName,
//     this.email,
//     this.connectAccount,
//     this.gender,
//     this.deviceToken,
//     this.image,
//     this.phone,
//     this.socialToken,
//     this.blocked,
//     this.type,
//     this.stripeConnectedAccount,
//     this.stripeCustomerId,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory User.fromJson(Map<String, dynamic> json) => User(
//     id: json["id"],
//     firstName: json["first_name"],
//     lastName: json["last_name"],
//     email: json["email"],
//     connectAccount: json["connect_account"],
//     gender: json["gender"],
//     deviceToken: json["device_token"],
//     image: json["image"],
//     phone: json["phone"],
//     socialToken: json["social_token"],
//     blocked: json["blocked"],
//     type: json["type"],
//     stripeConnectedAccount: json["stripe_connected_account"],
//     stripeCustomerId: json["stripe_customer_id"],
//     createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
//     updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "first_name": firstName,
//     "last_name": lastName,
//     "email": email,
//     "connect_account": connectAccount,
//     "gender": gender,
//     "device_token": deviceToken,
//     "image": image,
//     "phone": phone,
//     "social_token": socialToken,
//     "blocked": blocked,
//     "type": type,
//     "stripe_connected_account": stripeConnectedAccount,
//     "stripe_customer_id": stripeCustomerId,
//     "created_at": createdAt?.toIso8601String(),
//     "updated_at": updatedAt?.toIso8601String(),
//   };
// }

// class Autogenerated {
//   int? status;
//   List<FoodOrders>? foodOrders;

//   Autogenerated({this.status, this.foodOrders});

//   Autogenerated.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     if (json['food_orders'] != null) {
//       foodOrders = <FoodOrders>[];
//       json['food_orders'].forEach((v) {
//         foodOrders!.add(FoodOrders.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['status'] = status;
//     if (foodOrders != null) {
//       data['food_orders'] = foodOrders!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class FoodOrders {
//   int? id;
//   int? userId;
//   int? restaurantId;
//   int? driverId;
//   int? offerDiscount;
//   double? tax;
//   int? deliveryCharges;
//   int? subTotal;
//   double? total;
//   double? serviceFee;
//   String? orderType;
//   double? driverTip;
//   Null instructions;
//   String? status;
//   String? image;
//   Null deliverImage;
//   String? deliveryAddress;
//   String? scheduledDate;
//   String? dLat;
//   String? dLng;
//   String? orderedTime;
//   Null extraInstructions;
//   Null preparingTime;
//   String? deliveredTime;
//   Null nonce;
//   String? createdAt;
//   String? updatedAt;
//   String? driverEarning;
//   Null estDeliveryTime;
//   Null assignedAt;
//   Null pickedupAt;
//   Null deliveredAt;
//   Null acceptedAt;
//   Null droppedOffAt;
//   Null cancelledAt;
//   int? deliveryDistance;
//   List<OrderDetails>? orderDetails;
//   Payment? payment;
//   Restaurant? restaurant;
//   User? user;

//   FoodOrders(
//       {this.id,
//       this.userId,
//       this.restaurantId,
//       this.driverId,
//       this.offerDiscount,
//       this.tax,
//       this.deliveryCharges,
//       this.subTotal,
//       this.total,
//       this.serviceFee,
//       this.orderType,
//       this.driverTip,
//       this.instructions,
//       this.status,
//       this.image,
//       this.deliverImage,
//       this.deliveryAddress,
//       this.scheduledDate,
//       this.dLat,
//       this.dLng,
//       this.orderedTime,
//       this.extraInstructions,
//       this.preparingTime,
//       this.deliveredTime,
//       this.nonce,
//       this.createdAt,
//       this.updatedAt,
//       this.driverEarning,
//       this.estDeliveryTime,
//       this.assignedAt,
//       this.pickedupAt,
//       this.deliveredAt,
//       this.acceptedAt,
//       this.droppedOffAt,
//       this.cancelledAt,
//       this.deliveryDistance,
//       this.orderDetails,
//       this.payment,
//       this.restaurant,
//       this.user});

//   FoodOrders.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userId = json['user_id'];
//     restaurantId = json['restaurant_id'];
//     driverId = json['driver_id'];
//     offerDiscount = json['offer_discount'];
//     tax = json['tax'];
//     deliveryCharges = json['delivery_charges'];
//     subTotal = json['sub_total'];
//     total = json['total'];
//     serviceFee = json['service_fee'];
//     orderType = json['order_type'];
//     driverTip = json['driver_tip'];
//     instructions = json['instructions'];
//     status = json['status'];
//     image = json['image'];
//     deliverImage = json['deliver_image'];
//     deliveryAddress = json['delivery_address'];
//     scheduledDate = json['scheduled_date'];
//     dLat = json['d_lat'];
//     dLng = json['d_lng'];
//     orderedTime = json['ordered_time'];
//     extraInstructions = json['extra_instructions'];
//     preparingTime = json['preparing_time'];
//     deliveredTime = json['delivered_time'];
//     nonce = json['nonce'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     driverEarning = json['driver_earning'];
//     estDeliveryTime = json['est_delivery_time'];
//     assignedAt = json['assigned_at'];
//     pickedupAt = json['pickedup_at'];
//     deliveredAt = json['delivered_at'];
//     acceptedAt = json['accepted_at'];
//     droppedOffAt = json['dropped_off_at'];
//     cancelledAt = json['cancelled_at'];
//     deliveryDistance = json['delivery_distance'];
//     if (json['order_details'] != null) {
//       orderDetails = <OrderDetails>[];
//       json['order_details'].forEach((v) {
//         orderDetails!.add(OrderDetails.fromJson(v));
//       });
//     }
//     payment =
//         json['payment'] != null ? Payment.fromJson(json['payment']) : null;
//     restaurant = json['restaurant'] != null
//         ? Restaurant.fromJson(json['restaurant'])
//         : null;
//     user = json['user'] != null ? User.fromJson(json['user']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['user_id'] = userId;
//     data['restaurant_id'] = restaurantId;
//     data['driver_id'] = driverId;
//     data['offer_discount'] = offerDiscount;
//     data['tax'] = tax;
//     data['delivery_charges'] = deliveryCharges;
//     data['sub_total'] = subTotal;
//     data['total'] = total;
//     data['service_fee'] = serviceFee;
//     data['order_type'] = orderType;
//     data['driver_tip'] = driverTip;
//     data['instructions'] = instructions;
//     data['status'] = status;
//     data['image'] = image;
//     data['deliver_image'] = deliverImage;
//     data['delivery_address'] = deliveryAddress;
//     data['scheduled_date'] = scheduledDate;
//     data['d_lat'] = dLat;
//     data['d_lng'] = dLng;
//     data['ordered_time'] = orderedTime;
//     data['extra_instructions'] = extraInstructions;
//     data['preparing_time'] = preparingTime;
//     data['delivered_time'] = deliveredTime;
//     data['nonce'] = nonce;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     data['driver_earning'] = driverEarning;
//     data['est_delivery_time'] = estDeliveryTime;
//     data['assigned_at'] = assignedAt;
//     data['pickedup_at'] = pickedupAt;
//     data['delivered_at'] = deliveredAt;
//     data['accepted_at'] = acceptedAt;
//     data['dropped_off_at'] = droppedOffAt;
//     data['cancelled_at'] = cancelledAt;
//     data['delivery_distance'] = deliveryDistance;
//     if (orderDetails != null) {
//       data['order_details'] = orderDetails!.map((v) => v.toJson()).toList();
//     }
//     if (payment != null) {
//       data['payment'] = payment!.toJson();
//     }
//     if (restaurant != null) {
//       data['restaurant'] = restaurant!.toJson();
//     }
//     if (user != null) {
//       data['user'] = user!.toJson();
//     }
//     return data;
//   }
// }

// class OrderDetails {
//   int? id;
//   String? orderId;
//   String? userId;
//   String? productId;
//   String? price;
//   String? quantity;
//   String? productInstruction;
//   String? createdAt;
//   String? updatedAt;
//   // Name? name;
//   String? name;
//   List<OrderAddOns>? orderAddOns;

//   OrderDetails(
//       {this.id,
//       this.orderId,
//       this.userId,
//       this.productId,
//       this.price,
//       this.quantity,
//       this.productInstruction,
//       this.createdAt,
//       this.updatedAt,
//       this.name,
//       this.orderAddOns});

//   OrderDetails.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     orderId = json['order_id'];
//     userId = json['user_id'];
//     productId = json['product_id'];
//     price = json['price'];
//     quantity = json['quantity'];
//     productInstruction = json['product_instruction'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     // name = json['name'] != null ? Name.fromJson(json['name']) : null;
//     name = json['name']['name'];
//     if (json['order_add_ons'] != null) {
//       orderAddOns = <OrderAddOns>[];
//       json['order_add_ons'].forEach((v) {
//         orderAddOns!.add(OrderAddOns.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['order_id'] = orderId;
//     data['user_id'] = userId;
//     data['product_id'] = productId;
//     data['price'] = price;
//     data['quantity'] = quantity;
//     data['product_instruction'] = productInstruction;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     if (name != null) {
//       //data['name'] = name!.toJson();
//       data['name'] = name!;
//     }
//     if (orderAddOns != null) {
//       data['order_add_ons'] = orderAddOns!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class Name {
//   String? name;

//   Name({this.name});

//   Name.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['name'] = name;
//     return data;
//   }
// }

// class OrderAddOns {
//   int? id;
//   String? orderDetailId;
//   String? addonId;
//   String? createdAt;
//   String? updatedAt;
//   Addon? addon;

//   OrderAddOns(
//       {this.id,
//       this.orderDetailId,
//       this.addonId,
//       this.createdAt,
//       this.updatedAt,
//       this.addon});

//   OrderAddOns.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     orderDetailId = json['order_detail_id'];
//     addonId = json['addon_id'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     addon = json['addon'] != null ? Addon.fromJson(json['addon']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['order_detail_id'] = orderDetailId;
//     data['addon_id'] = addonId;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     if (addon != null) {
//       data['addon'] = addon!.toJson();
//     }
//     return data;
//   }
// }

// class Addon {
//   int? id;
//   String? name;
//   String? addOnTitleId;
//   String? productId;
//   String? isRequired;
//   String? price;
//   String? createdAt;
//   String? updatedAt;
//   AddOnTitle? addOnTitle;

//   Addon(
//       {this.id,
//       this.name,
//       this.addOnTitleId,
//       this.productId,
//       this.isRequired,
//       this.price,
//       this.createdAt,
//       this.updatedAt,
//       this.addOnTitle});

//   Addon.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     addOnTitleId = json['add_on_title_id'];
//     productId = json['product_id'];
//     isRequired = json['is_required'];
//     price = json['price'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     addOnTitle = json['add_on_title'] != null
//         ? AddOnTitle.fromJson(json['add_on_title'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = name;
//     data['add_on_title_id'] = addOnTitleId;
//     data['product_id'] = productId;
//     data['is_required'] = isRequired;
//     data['price'] = price;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     if (addOnTitle != null) {
//       data['add_on_title'] = addOnTitle!.toJson();
//     }
//     return data;
//   }
// }

// class AddOnTitle {
//   int? id;
//   String? title;
//   String? restaurantId;
//   String? createdAt;
//   String? updatedAt;

//   AddOnTitle(
//       {this.id, this.title, this.restaurantId, this.createdAt, this.updatedAt});

//   AddOnTitle.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     title = json['title'];
//     restaurantId = json['restaurant_id'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['title'] = title;
//     data['restaurant_id'] = restaurantId;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     return data;
//   }
// }

// class Payment {
//   int? id;
//   String? paymentableId;
//   String? paymentableType;
//   String? subTotal;
//   String? deliveryCharges;
//   String? discount;
//   String? adminCommission;
//   String? total;
//   String? driverEarning;
//   String? driverTip;
//   String? paymentMode;
//   String? paymentStatus;
//   Null payoutAmount;
//   String? providerId;
//   String? transactionId;
//   String? status;
//   String? restaurantPayment;
//   Null restaurantTransactionId;
//   String? createdAt;
//   String? updatedAt;
//   String? service;
//   String? tax;

//   Payment(
//       {this.id,
//       this.paymentableId,
//       this.paymentableType,
//       this.subTotal,
//       this.deliveryCharges,
//       this.discount,
//       this.adminCommission,
//       this.total,
//       this.driverEarning,
//       this.driverTip,
//       this.paymentMode,
//       this.paymentStatus,
//       this.payoutAmount,
//       this.providerId,
//       this.transactionId,
//       this.status,
//       this.restaurantPayment,
//       this.restaurantTransactionId,
//       this.createdAt,
//       this.updatedAt,
//       this.service,
//       this.tax});

//   Payment.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     paymentableId = json['paymentable_id'];
//     paymentableType = json['paymentable_type'];
//     subTotal = json['sub_total'];
//     deliveryCharges = json['delivery_charges'];
//     discount = json['discount'];
//     adminCommission = json['admin_commission'];
//     total = json['total'];
//     driverEarning = json['driver_earning'];
//     driverTip = json['driver_tip'];
//     paymentMode = json['payment_mode'];
//     paymentStatus = json['payment_status'];
//     payoutAmount = json['payout_amount'];
//     providerId = json['provider_id'];
//     transactionId = json['transaction_id'];
//     status = json['status'];
//     restaurantPayment = json['restaurant_payment'];
//     restaurantTransactionId = json['restaurant_transaction_id'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     service = json['service'];
//     tax = json['tax'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['paymentable_id'] = paymentableId;
//     data['paymentable_type'] = paymentableType;
//     data['sub_total'] = subTotal;
//     data['delivery_charges'] = deliveryCharges;
//     data['discount'] = discount;
//     data['admin_commission'] = adminCommission;
//     data['total'] = total;
//     data['driver_earning'] = driverEarning;
//     data['driver_tip'] = driverTip;
//     data['payment_mode'] = paymentMode;
//     data['payment_status'] = paymentStatus;
//     data['payout_amount'] = payoutAmount;
//     data['provider_id'] = providerId;
//     data['transaction_id'] = transactionId;
//     data['status'] = status;
//     data['restaurant_payment'] = restaurantPayment;
//     data['restaurant_transaction_id'] = restaurantTransactionId;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     data['service'] = service;
//     data['tax'] = tax;
//     return data;
//   }
// }

// class Restaurant {
//   int? id;
//   int? userId;
//   String? foodicId;
//   String? name;
//   String? userName;
//   String? slug;
//   String? email;
//   String? password;
//   String? slogan;
//   String? logo;
//   String? coverImage;
//   String? services;
//   String? serviceType;
//   int? deliveryCharges;
//   String? city;
//   int? tax;
//   String? address;
//   String? latitude;
//   String? longitude;
//   String? phone;
//   String? description;
//   Null minOrder;
//   Null avgDeliveryTime;
//   Null avgPickupTime;
//   Null deliveryRange;
//   String? polygone;
//   int? adminCommission;
//   int? approved;
//   String? delivery;
//   String? vouchers;
//   String? deal;
//   int? isOpen;
//   int? featured;
//   Null keywords;
//   String? accountName;
//   String? accountNumber;
//   String? createdAt;
//   String? updatedAt;
//   String? bankName;
//   String? swiftCode;
//   String? routing;

//   Restaurant(
//       {this.id,
//       this.userId,
//       this.foodicId,
//       this.name,
//       this.userName,
//       this.slug,
//       this.email,
//       this.password,
//       this.slogan,
//       this.logo,
//       this.coverImage,
//       this.services,
//       this.serviceType,
//       this.deliveryCharges,
//       this.city,
//       this.tax,
//       this.address,
//       this.latitude,
//       this.longitude,
//       this.phone,
//       this.description,
//       this.minOrder,
//       this.avgDeliveryTime,
//       this.avgPickupTime,
//       this.deliveryRange,
//       this.polygone,
//       this.adminCommission,
//       this.approved,
//       this.delivery,
//       this.vouchers,
//       this.deal,
//       this.isOpen,
//       this.featured,
//       this.keywords,
//       this.accountName,
//       this.accountNumber,
//       this.createdAt,
//       this.updatedAt,
//       this.bankName,
//       this.swiftCode,
//       this.routing});

//   Restaurant.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userId = json['user_id'];
//     foodicId = json['foodic_id'];
//     name = json['name'];
//     userName = json['user_name'];
//     slug = json['slug'];
//     email = json['email'];
//     password = json['password'];
//     slogan = json['slogan'];
//     logo = json['logo'];
//     coverImage = json['cover_image'];
//     services = json['services'];
//     serviceType = json['service_type'];
//     deliveryCharges = json['delivery_charges'];
//     city = json['city'];
//     tax = json['tax'];
//     address = json['address'];
//     latitude = json['latitude'];
//     longitude = json['longitude'];
//     phone = json['phone'];
//     description = json['description'];
//     minOrder = json['min_order'];
//     avgDeliveryTime = json['avg_delivery_time'];
//     avgPickupTime = json['avg_pickup_time'];
//     deliveryRange = json['delivery_range'];
//     polygone = json['polygone'];
//     adminCommission = json['admin_commission'];
//     approved = json['approved'];
//     delivery = json['delivery'];
//     vouchers = json['vouchers'];
//     deal = json['deal'];
//     isOpen = json['is_open'];
//     featured = json['featured'];
//     keywords = json['keywords'];
//     accountName = json['account_name'];
//     accountNumber = json['account_number'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     bankName = json['bank_name'];
//     swiftCode = json['swift_code'];
//     routing = json['routing'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['user_id'] = userId;
//     data['foodic_id'] = foodicId;
//     data['name'] = name;
//     data['user_name'] = userName;
//     data['slug'] = slug;
//     data['email'] = email;
//     data['password'] = password;
//     data['slogan'] = slogan;
//     data['logo'] = logo;
//     data['cover_image'] = coverImage;
//     data['services'] = services;
//     data['service_type'] = serviceType;
//     data['delivery_charges'] = deliveryCharges;
//     data['city'] = city;
//     data['tax'] = tax;
//     data['address'] = address;
//     data['latitude'] = latitude;
//     data['longitude'] = longitude;
//     data['phone'] = phone;
//     data['description'] = description;
//     data['min_order'] = minOrder;
//     data['avg_delivery_time'] = avgDeliveryTime;
//     data['avg_pickup_time'] = avgPickupTime;
//     data['delivery_range'] = deliveryRange;
//     data['polygone'] = polygone;
//     data['admin_commission'] = adminCommission;
//     data['approved'] = approved;
//     data['delivery'] = delivery;
//     data['vouchers'] = vouchers;
//     data['deal'] = deal;
//     data['is_open'] = isOpen;
//     data['featured'] = featured;
//     data['keywords'] = keywords;
//     data['account_name'] = accountName;
//     data['account_number'] = accountNumber;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     data['bank_name'] = bankName;
//     data['swift_code'] = swiftCode;
//     data['routing'] = routing;
//     return data;
//   }
// }

// class User {
//   int? id;
//   String? firstName;
//   String? lastName;
//   String? email;
//   String? connectAccount;
//   String? gender;
//   String? deviceToken;
//   String? image;
//   String? phone;
//   Null socialToken;
//   String? blocked;
//   String? type;
//   String? createdAt;
//   String? updatedAt;

//   User(
//       {this.id,
//       this.firstName,
//       this.lastName,
//       this.email,
//       this.connectAccount,
//       this.gender,
//       this.deviceToken,
//       this.image,
//       this.phone,
//       this.socialToken,
//       this.blocked,
//       this.type,
//       this.createdAt,
//       this.updatedAt});

//   User.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     firstName = json['first_name'];
//     lastName = json['last_name'];
//     email = json['email'];
//     connectAccount = json['connect_account'];
//     gender = json['gender'];
//     deviceToken = json['device_token'];
//     image = json['image'];
//     phone = json['phone'];
//     socialToken = json['social_token'];
//     blocked = json['blocked'];
//     type = json['type'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['first_name'] = firstName;
//     data['last_name'] = lastName;
//     data['email'] = email;
//     data['connect_account'] = connectAccount;
//     data['gender'] = gender;
//     data['device_token'] = deviceToken;
//     data['image'] = image;
//     data['phone'] = phone;
//     data['social_token'] = socialToken;
//     data['blocked'] = blocked;
//     data['type'] = type;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     return data;
//   }
// }
// To parse this JSON data, do
//
//     final userOrdersModel = userOrdersModelFromJson(jsonString);

import 'dart:convert';

import 'package:dropper/utils/localization/localization_controller.dart';

UserOrdersModel userOrdersModelFromJson(String str) =>
    UserOrdersModel.fromJson(json.decode(str));

String userOrdersModelToJson(UserOrdersModel data) =>
    json.encode(data.toJson());

class UserOrdersModel {
  int? status;
  List<FoodOrder>? foodOrders;

  UserOrdersModel({
    this.status,
    this.foodOrders,
  });

  factory UserOrdersModel.fromJson(Map<String, dynamic> json) =>
      UserOrdersModel(
        status: json["status"],
        foodOrders: json["food_orders"] == null
            ? []
            : List<FoodOrder>.from(
                json["food_orders"]!.map((x) => FoodOrder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "food_orders": foodOrders == null
            ? []
            : List<dynamic>.from(foodOrders!.map((x) => x.toJson())),
      };
}

class FoodOrder {
  int? id;
  int? userId;
  int? restaurantId;
  int? driverId;
  double? offerDiscount;
  double? tax;
  double? deliveryCharges;
  double? subTotal;
  double? total;
  double? serviceFee;
  String? orderType;
  double? driverTip;
  String? instructions;
  String? status;
  String? image;
  String? deliverImage;
  String? deliveryAddress;
  DateTime? scheduledDate;
  String? dLat;
  String? dLng;
  String? orderedTime;
  String? extraInstructions;
  String? preparingTime;
  String? deliveredTime;
  String? nonce;
  DateTime? createdAt;
  DateTime? updatedAt;
  double? driverEarning;
  DateTime? estDeliveryTime;
  DateTime? assignedAt;
  DateTime? pickedupAt;
  DateTime? deliveredAt;
  DateTime? acceptedAt;
  DateTime? droppedOffAt;
  DateTime? cancelledAt;
  int? deliveryDistance;
  List<OrderDetails>? orderDetails;
  Payment? payment;
  Restaurant? restaurant;
  User? user;

  FoodOrder({
    this.id,
    this.userId,
    this.restaurantId,
    this.driverId,
    this.offerDiscount,
    this.tax,
    this.deliveryCharges,
    this.subTotal,
    this.total,
    this.serviceFee,
    this.orderType,
    this.driverTip,
    this.instructions,
    this.status,
    this.image,
    this.deliverImage,
    this.deliveryAddress,
    this.scheduledDate,
    this.dLat,
    this.dLng,
    this.orderedTime,
    this.extraInstructions,
    this.preparingTime,
    this.deliveredTime,
    this.nonce,
    this.createdAt,
    this.updatedAt,
    this.driverEarning,
    this.estDeliveryTime,
    this.assignedAt,
    this.pickedupAt,
    this.deliveredAt,
    this.acceptedAt,
    this.droppedOffAt,
    this.cancelledAt,
    this.deliveryDistance,
    this.orderDetails,
    this.payment,
    this.restaurant,
    this.user,
  });

  factory FoodOrder.fromJson(Map<String, dynamic> json) => FoodOrder(
        id: json["id"],
        userId: json["user_id"],
        restaurantId: json["restaurant_id"],
        driverId: json["driver_id"],
        offerDiscount: (json["offer_discount"] ?? 0).toDouble(),
        tax: (json["tax"] ?? 0).toDouble(),
        deliveryCharges: (json["delivery_charges"] ?? 0).toDouble(),
        subTotal: (json["sub_total"] ?? 0).toDouble(),
        total: (json["total"] ?? 0).toDouble(),
        serviceFee: (json["service_fee"] ?? 0).toDouble(),
        driverTip: (json["driver_tip"] ?? 0).toDouble(),
        driverEarning: (json["driver_earning"] ?? 0).toDouble(),
        orderType: json["order_type"],
        instructions: json["instructions"],
        status: json["status"],
        image: json["image"],
        deliverImage: json["deliver_image"],
        deliveryAddress: json["delivery_address"],
        scheduledDate: _parseDate(json["scheduled_date"]),
        createdAt: _parseDate(json["created_at"]),
        updatedAt: _parseDate(json["updated_at"]),
        estDeliveryTime: _parseDate(json["est_delivery_time"]),
        assignedAt: _parseDate(json["assigned_at"]),
        pickedupAt: _parseDate(json["pickedup_at"]),
        deliveredAt: _parseDate(json["delivered_at"]),
        acceptedAt: _parseDate(json["accepted_at"]),
        droppedOffAt: _parseDate(json["dropped_off_at"]),
        cancelledAt: _parseDate(json["cancelled_at"]),
        dLat: json["d_lat"],
        dLng: json["d_lng"],
        orderedTime: json["ordered_time"],
        extraInstructions: json["extra_instructions"],
        preparingTime: json["preparing_time"],
        deliveredTime: json["delivered_time"],
        nonce: json["nonce"],
        deliveryDistance: json["delivery_distance"],
        orderDetails:
            (json["order_details"] != null && json["order_details"] is List)
                ? List<OrderDetails>.from(
                    json["order_details"].map((x) => OrderDetails.fromJson(x)))
                : [],
        payment:
            json["payment"] == null ? null : Payment.fromJson(json["payment"]),
        restaurant: json["restaurant"] == null
            ? null
            : Restaurant.fromJson(json["restaurant"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
      );

  static DateTime? _parseDate(dynamic date) {
    if (date == null || date.toString().isEmpty) return null;
    try {
      return DateTime.parse(date.toString());
    } catch (e) {
      return null;
    }
  }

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
        "scheduled_date": scheduledDate?.toIso8601String(),
        "d_lat": dLat,
        "d_lng": dLng,
        "ordered_time": orderedTime,
        "extra_instructions": extraInstructions,
        "preparing_time": preparingTime,
        "delivered_time": deliveredTime,
        "nonce": nonce,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "est_delivery_time": estDeliveryTime?.toIso8601String(),
        "assigned_at": assignedAt?.toIso8601String(),
        "pickedup_at": pickedupAt?.toIso8601String(),
        "delivered_at": deliveredAt?.toIso8601String(),
        "accepted_at": acceptedAt?.toIso8601String(),
        "dropped_off_at": droppedOffAt?.toIso8601String(),
        "cancelled_at": cancelledAt?.toIso8601String(),
        "delivery_distance": deliveryDistance,
        "order_details": orderDetails?.map((x) => x.toJson()).toList(),
        "payment": payment?.toJson(),
        "restaurant": restaurant?.toJson(),
        "user": user?.toJson(),
      };
}

class OrderDetails {
  int? id;
  String? orderId;
  String? userId;
  String? productId;
  String? price;
  String? quantity;
  String? productInstruction;
  DateTime? createdAt;
  DateTime? updatedAt;
  Name? name;
  List<OrderAddOn>? orderAddOns;

  OrderDetails({
    this.id,
    this.orderId,
    this.userId,
    this.productId,
    this.price,
    this.quantity,
    this.productInstruction,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.orderAddOns,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) => OrderDetails(
        id: json["id"],
        orderId: json["order_id"],
        userId: json["user_id"],
        productId: json["product_id"],
        price: json["price"],
        quantity: json["quantity"],
        productInstruction: json["product_instruction"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        orderAddOns: json["order_add_ons"] == null
            ? []
            : List<OrderAddOn>.from(
                json["order_add_ons"]!.map((x) => OrderAddOn.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "user_id": userId,
        "product_id": productId,
        "price": price,
        "quantity": quantity,
        "product_instruction": productInstruction,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "name": name?.toJson(),
        "order_add_ons": orderAddOns == null
            ? []
            : List<dynamic>.from(orderAddOns!.map((x) => x.toJson())),
      };
}

class Name {
  String? name;
  String? frName;

  Name({
    this.name,
    this.frName,
  });

  factory Name.fromJson(Map<String, dynamic> json) => Name(
        name: json["name"],
        frName: json["fr_name"], // French key
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "fr_name": frName,
      };

  String get localizedName {
    final lang = box.read('langCountry') ?? 'US';
    return lang == 'FR' && frName != null && frName!.isNotEmpty
        ? frName!
        : name ?? '';
  }
}

class OrderAddOn {
  int? id;
  String? orderDetailId;
  String? addonId;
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
  String? addOnTitleId;
  String? productId;
  String? isRequired;
  String? price;
  DateTime? createdAt;
  DateTime? updatedAt;
  AddOnTitle? addOnTitle;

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
        price: json["price"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        addOnTitle: json["add_on_title"] == null
            ? null
            : AddOnTitle.fromJson(json["add_on_title"]),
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
        "add_on_title": addOnTitle?.toJson(),
      };
}

class AddOnTitle {
  int? id;
  String? title;
  String? restaurantId;
  DateTime? createdAt;
  DateTime? updatedAt;

  AddOnTitle({
    this.id,
    this.title,
    this.restaurantId,
    this.createdAt,
    this.updatedAt,
  });

  factory AddOnTitle.fromJson(Map<String, dynamic> json) => AddOnTitle(
        id: json["id"],
        title: json["title"],
        restaurantId: json["restaurant_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "restaurant_id": restaurantId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Payment {
  int? id;
  String? paymentableId;
  String? paymentableType;
  String? subTotal;
  String? deliveryCharges;
  String? discount;
  String? adminCommission;
  String? total;
  String? driverEarning;
  String? driverTip;
  String? paymentMode;
  String? paymentStatus;
  dynamic payoutAmount;
  String? providerId;
  String? transactionId;
  String? status;
  String? restaurantPayment;
  dynamic restaurantTransactionId;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? service;
  String? tax;

  Payment({
    this.id,
    this.paymentableId,
    this.paymentableType,
    this.subTotal,
    this.deliveryCharges,
    this.discount,
    this.adminCommission,
    this.total,
    this.driverEarning,
    this.driverTip,
    this.paymentMode,
    this.paymentStatus,
    this.payoutAmount,
    this.providerId,
    this.transactionId,
    this.status,
    this.restaurantPayment,
    this.restaurantTransactionId,
    this.createdAt,
    this.updatedAt,
    this.service,
    this.tax,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json["id"],
        paymentableId: json["paymentable_id"],
        paymentableType: json["paymentable_type"],
        subTotal: json["sub_total"],
        deliveryCharges: json["delivery_charges"],
        discount: json["discount"],
        adminCommission: json["admin_commission"],
        total: json["total"],
        driverEarning: json["driver_earning"],
        driverTip: json["driver_tip"],
        paymentMode: json["payment_mode"],
        paymentStatus: json["payment_status"],
        payoutAmount: json["payout_amount"],
        providerId: json["provider_id"],
        transactionId: json["transaction_id"],
        status: json["status"],
        restaurantPayment: json["restaurant_payment"],
        restaurantTransactionId: json["restaurant_transaction_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        service: json["service"],
        tax: json["tax"],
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
        "restaurant_payment": restaurantPayment,
        "restaurant_transaction_id": restaurantTransactionId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "service": service,
        "tax": tax,
      };
}

class Restaurant {
  int? id;
  int? userId;
  String? foodicId;
  String? name;
  String? userName;
  String? slug;
  String? email;
  String? password;
  String? slogan;
  String? logo;
  String? coverImage;
  String? services;
  String? serviceType;
  int? deliveryCharges;
  String? city;
  int? tax;
  String? address;
  String? latitude;
  String? longitude;
  String? phone;
  String? description;
  dynamic minOrder;
  dynamic avgDeliveryTime;
  dynamic avgPickupTime;
  dynamic deliveryRange;
  String? polygone;
  int? adminCommission;
  int? approved;
  String? delivery;
  String? vouchers;
  String? deal;
  int? isOpen;
  int? featured;
  dynamic keywords;
  String? accountName;
  String? accountNumber;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? bankName;
  String? swiftCode;
  String? routing;

  Restaurant({
    this.id,
    this.userId,
    this.foodicId,
    this.name,
    this.userName,
    this.slug,
    this.email,
    this.password,
    this.slogan,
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
    this.minOrder,
    this.avgDeliveryTime,
    this.avgPickupTime,
    this.deliveryRange,
    this.polygone,
    this.adminCommission,
    this.approved,
    this.delivery,
    this.vouchers,
    this.deal,
    this.isOpen,
    this.featured,
    this.keywords,
    this.accountName,
    this.accountNumber,
    this.createdAt,
    this.updatedAt,
    this.bankName,
    this.swiftCode,
    this.routing,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        id: json["id"],
        userId: json["user_id"],
        foodicId: json["foodic_id"],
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
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        bankName: json["bank_name"],
        swiftCode: json["swift_code"],
        routing: json["routing"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "foodic_id": foodicId,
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
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "bank_name": bankName,
        "swift_code": swiftCode,
        "routing": routing,
      };
}

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? connectAccount;
  String? gender;
  String? deviceToken;
  String? image;
  String? phone;
  dynamic socialToken;
  String? blocked;
  String? type;
  DateTime? createdAt;
  DateTime? updatedAt;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.connectAccount,
    this.gender,
    this.deviceToken,
    this.image,
    this.phone,
    this.socialToken,
    this.blocked,
    this.type,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        email: json["email"],
        connectAccount: json["connect_account"],
        gender: json["gender"],
        deviceToken: json["device_token"],
        image: json["image"],
        phone: json["phone"],
        socialToken: json["social_token"],
        blocked: json["blocked"],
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
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "connect_account": connectAccount,
        "gender": gender,
        "device_token": deviceToken,
        "image": image,
        "phone": phone,
        "social_token": socialToken,
        "blocked": blocked,
        "type": type,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
