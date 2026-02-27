import '../../../Utils/app_imports/app_imports.dart';

// class BankModel {
//   int? statusCode;
//   String? message;
//   List<BankData>? data;

//   BankModel({
//     this.statusCode,
//     this.message,
//     this.data,
//   });

//   factory BankModel.fromJson(Map<String, dynamic> json) => BankModel(
//     statusCode: json["status_code"],
//     message: json["message"],
//     data: json["data"] == null ? [] : List<BankData>.from(json["data"]!.map((x) => BankData.fromJson(x))),
//   );

//   Map<String, dynamic> toJson() => {
//     "status_code": statusCode,
//     "message": message,
//     "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
//   };
// }

// class BankData {
//   int? id;  // Changed from String? to int?
//   int? userId;  // Changed from String? to int?
//   String? bankIdInStripe;
//   String? last4;
//   String? bankName;
//   String? status;
//   int? defaultCard;  // Changed from String? to int? since API returns 1/0
//   dynamic createdAt;
//   dynamic updatedAt;

//   BankData({
//     this.id,
//     this.userId,
//     this.bankIdInStripe,
//     this.last4,
//     this.bankName,
//     this.status,
//     this.defaultCard,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory BankData.fromJson(Map<String, dynamic> json) => BankData(
//     id: json["id"] as int?,  // Safe cast to int
//     userId: json["user_id"] as int?,  // Safe cast to int
//     bankIdInStripe: json["bank_id_in_stripe"] as String?,
//     last4: json["last4"] as String?,
//     bankName: json["bank_name"] as String?,
//     status: json["status"] as String?,
//     defaultCard: json["default"] as int?,  // Safe cast to int
//     createdAt: json["created_at"],
//     updatedAt: json["updated_at"],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "user_id": userId,
//     "bank_id_in_stripe": bankIdInStripe,
//     "last4": last4,
//     "bank_name": bankName,
//     "status": status,
//     "default": defaultCard,  // Fixed key name
//     "created_at": createdAt,
//     "updated_at": updatedAt,
//   };

//   bool checkDefault() {
//     debugPrint("DefaultCard:: $defaultCard");
//     // Since defaultCard is now int?, check for 1
//     return defaultCard == 1;
//   }
// }









class BankModel {
  bool? status;
  List<BankData>? bankAccounts;

  BankModel({
    this.status,
    this.bankAccounts,
  });

  BankModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['bank_accounts'] != null) {
      bankAccounts = <BankData>[];
      json['bank_accounts'].forEach((v) {
        bankAccounts!.add(BankData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (bankAccounts != null) {
      data['bank_accounts'] = bankAccounts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BankData {
  String? bankName;
  String? country;
  String? currency;
  String? last4;
  String? routingNumber;
  String? status;
  bool? isDefault; // For UI purposes

  BankData({
    this.bankName,
    this.country,
    this.currency,
    this.last4,
    this.routingNumber,
    this.status,
    this.isDefault = false,
  });

  BankData.fromJson(Map<String, dynamic> json) {
    bankName = json['bank_name'];
    country = json['country'];
    currency = json['currency'];
    last4 = json['last4'];
    routingNumber = json['routing_number'];
    status = json['status'];
    isDefault = json['is_default'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bank_name'] = bankName;
    data['country'] = country;
    data['currency'] = currency;
    data['last4'] = last4;
    data['routing_number'] = routingNumber;
    data['status'] = status;
    data['is_default'] = isDefault;
    return data;
  }

  /// Helper method to check if this is the default bank
  bool checkDefault() {
    return isDefault ?? false;
  }

  /// Get status color based on verification status
  Color getStatusColor() {
    switch (status?.toLowerCase()) {
      case 'verified':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// Get formatted status text
  String getStatusText() {
    return status?.toUpperCase() ?? 'UNKNOWN';
  }
}