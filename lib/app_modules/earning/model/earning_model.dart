import 'package:dropper/app_modules/home/model/new_order_model.dart';
import 'package:intl/intl.dart';

class EarningModel {
  final double totalEarnings;
  final double todayEarnings;
  final double weekEarnings;
  final double monthEarnings;
  final List<Transaction> transactions;

  EarningModel({
    required this.totalEarnings,
    required this.todayEarnings,
    required this.weekEarnings,
    required this.monthEarnings,
    required this.transactions,
  });

  // Factory constructor for sample data or API parsing
  factory EarningModel.fromJson(Map<String, dynamic> json) {
    final transactions = (json['transactions'] as List)
        .map((t) => Transaction.fromJson(t))
        .toList();
    return EarningModel(
      totalEarnings: json['totalEarnings'].toDouble(),
      todayEarnings: json['todayEarnings'].toDouble(),
      weekEarnings: json['weekEarnings'].toDouble(),
      monthEarnings: json['monthEarnings'].toDouble(),
      transactions: transactions,
    );
  }
}

class Transaction {
  final String id;
  final double amount;
  final DateTime date;
  final String orderId;
  final String customerName;
  final String status;
  final String?
      type; // New field to distinguish transaction types (e.g., 'ride', 'earning', etc.)
  final String?
      associatedRideId; // Optional field to link to a ride if applicable

  Transaction({
    required this.id,
    required this.amount,
    required this.date,
    required this.orderId,
    required this.customerName,
    required this.status,
    this.type,
    this.associatedRideId,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
      orderId: json['orderId'],
      customerName: json['customerName'],
      status: json['status'],
      type: json['type'],
      associatedRideId: json['associatedRideId'],
    );
  }

  String get formattedDate => DateFormat('MMM dd, yyyy').format(date);
  String get formattedAmount => '\$${amount.toStringAsFixed(2)}';
}

// Model for the entire response
class EarningsResponse {
  final int statusCode;
  final String message;
  final EarningsData data;

  EarningsResponse({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  // Factory constructor to create an instance from JSON
  factory EarningsResponse.fromJson(Map<String, dynamic> json) {
    return EarningsResponse(
      statusCode: json['status_code'] as int,
      message: json['message'] as String,
      data: EarningsData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  // Convert instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'status_code': statusCode,
      'message': message,
      'data': data.toJson(),
    };
  }

  @override
  String toString() {
    return 'EarningsResponse(statusCode: $statusCode, message: $message, data: $data)';
  }
}

// Model for the 'data' field
// class EarningsData {
//   final String availableWithdrawal;
//   final String thisWeekEarning;
//   final String thisWeekOrder;
//   final String thisWeekTipAmount;
//   final List<EarningsTrend> earningsTrend;
//   final List<TransactionHistoryOrder> transactionHistoryOrders;

//   EarningsData({
//     required this.availableWithdrawal,
//     required this.thisWeekEarning,
//     required this.thisWeekOrder,
//     required this.thisWeekTipAmount,
//     required this.earningsTrend,
//     required this.transactionHistoryOrders,
//   });

//   factory EarningsData.fromJson(Map<String, dynamic> json) {
//     return EarningsData(
//       availableWithdrawal: json['available_withdrawal'] as String,
//       thisWeekEarning: json['this_week_earning'] as String,
//       thisWeekOrder: json['this_week_order'] as String,
//       thisWeekTipAmount: json['this_week_tip_amount'] as String,
//       earningsTrend: (json['earnings_trend'] as List<dynamic>)
//           .map((e) => EarningsTrend.fromJson(e as Map<String, dynamic>))
//           .toList(),
//       transactionHistoryOrders:
//           (json['transaction_history_orders'] as List<dynamic>)
//               .map((e) =>
//                   TransactionHistoryOrder.fromJson(e as Map<String, dynamic>))
//               .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'available_withdrawal': availableWithdrawal,
//       'this_week_earning': thisWeekEarning,
//       'this_week_order': thisWeekOrder,
//       'this_week_tip_amount': thisWeekTipAmount,
//       'earnings_trend': earningsTrend.map((e) => e.toJson()).toList(),
//       'transaction_history_orders':
//           transactionHistoryOrders.map((e) => e.toJson()).toList(),
//     };
//   }

//   @override
//   String toString() {
//     return 'EarningsData(availableWithdrawal: $availableWithdrawal, '
//         'thisWeekEarning: $thisWeekEarning, thisWeekOrder: $thisWeekOrder, '
//         'thisWeekTipAmount: $thisWeekTipAmount, earningsTrend: $earningsTrend, '
//         'transactionHistoryOrders: $transactionHistoryOrders)';
//   }
// }
class EarningsData {
  final String availableWithdrawal;
  final String thisWeekEarning;
  final String thisWeekOrder;
  final String thisWeekTipAmount;
  final List<EarningsTrend> earningsTrend;
  final List<NewOrder> transactionHistoryOrders;

  EarningsData({
    required this.availableWithdrawal,
    required this.thisWeekEarning,
    required this.thisWeekOrder,
    required this.thisWeekTipAmount,
    required this.earningsTrend,
    required this.transactionHistoryOrders,
  });

  factory EarningsData.fromJson(Map<String, dynamic> json) {
    return EarningsData(
      availableWithdrawal: json['available_withdrawal']?.toString() ?? '0',
      thisWeekEarning: json['this_week_earning']?.toString() ?? '0',
      thisWeekOrder: json['this_week_order']?.toString() ?? '0',
      thisWeekTipAmount: json['this_week_tip_amount']?.toString() ?? '0',
      earningsTrend: json['earnings_trend'] != null
          ? (json['earnings_trend'] as List<dynamic>)
              .map((e) => EarningsTrend.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      transactionHistoryOrders: json['transaction_history_orders'] != null
          ? (json['transaction_history_orders'] as List<dynamic>)
              .map((e) =>
                  NewOrder.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'available_withdrawal': availableWithdrawal,
      'this_week_earning': thisWeekEarning,
      'this_week_order': thisWeekOrder,
      'this_week_tip_amount': thisWeekTipAmount,
      'earnings_trend': earningsTrend.map((e) => e.toJson()).toList(),
      'transaction_history_orders':
          transactionHistoryOrders.map((e) => e.toJson()).toList(),
    };
  }
}

// Model for each 'earnings_trend' entry
class EarningsTrend {
  final String date;
  final double amount;

  EarningsTrend({
    required this.date,
    required this.amount,
  });

  factory EarningsTrend.fromJson(Map<String, dynamic> json) {
    return EarningsTrend(
      date: json['date']?.toString() ?? '',
      amount: _parseDouble(json['amount']),
    );
  }

  Map<String, dynamic> toJson() => {'date': date, 'amount': amount};
}

// ==================== TRANSACTION HISTORY ORDER MODEL ====================
class TransactionHistoryOrder {
  final int id;
  final int userId;
  final int? driverId;
  final int? vehicleId;
  final String pickupAddress;
  final String pickupLat;
  final String pickupLong;
  final String? pickupContactPhone;
  final String? pickupNotes;
  final String deliveryAddress;
  final String deliveryLat;
  final String deliveryLong;
  final String? deliveryContactPhone;
  final String? deliveryNotes;
  final String? instruction;
  final double subTotal;
  final double total;
  final double serviceFee;
  final String? scheduledAt;
  final String? assignedAt;
  final String? pickedAt;
  final String? deliveredAt;
  final String? canceledAt;
  final String? completedAt;
  final int qty;
  final double weight;
  final String category;
  final String status;
  final String? transactionId;
  final String paymentStatus;
  final String createdAt;
  final String updatedAt;
  final String pickupPerson;
  final String deliveryPerson;
  final String deliveryTime;
  final String deliveryDistance;
  final double deliveryCharges;
  final double? driverTip;

  TransactionHistoryOrder({
    required this.id,
    required this.userId,
    this.driverId,
    this.vehicleId,
    required this.pickupAddress,
    required this.pickupLat,
    required this.pickupLong,
    this.pickupContactPhone,
    this.pickupNotes,
    required this.deliveryAddress,
    required this.deliveryLat,
    required this.deliveryLong,
    this.deliveryContactPhone,
    this.deliveryNotes,
    this.instruction,
    required this.subTotal,
    required this.total,
    required this.serviceFee,
    this.scheduledAt,
    this.assignedAt,
    this.pickedAt,
    this.deliveredAt,
    this.canceledAt,
    this.completedAt,
    required this.qty,
    required this.weight,
    required this.category,
    required this.status,
    this.transactionId,
    required this.paymentStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.pickupPerson,
    required this.deliveryPerson,
    required this.deliveryTime,
    required this.deliveryDistance,
    required this.deliveryCharges,
    this.driverTip,
  });

  factory TransactionHistoryOrder.fromJson(Map<String, dynamic> json) {
    return TransactionHistoryOrder(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      driverId: json['driver_id'] as int?,
      vehicleId: json['vehicle_id'] as int?,
      pickupAddress: json['pickup_address']?.toString() ?? '',
      pickupLat: json['pickup_lat']?.toString() ?? '0',
      pickupLong: json['pickup_long']?.toString() ?? '0',
      pickupContactPhone: json['pickup_contact_phone']?.toString(),
      pickupNotes: json['pickup_notes']?.toString(),
      deliveryAddress: json['delivery_address']?.toString() ?? '',
      deliveryLat: json['delivery_lat']?.toString() ?? '0',
      deliveryLong: json['delivery_long']?.toString() ?? '0',
      deliveryContactPhone: json['delivery_contact_phone']?.toString(),
      deliveryNotes: json['delivery_notes']?.toString(),
      instruction: json['instruction']?.toString(),
      subTotal: _parseDouble(json['sub_total']),
      total: _parseDouble(json['total']),
      serviceFee: _parseDouble(json['service_fee']),
      scheduledAt: json['scheduled_at']?.toString(),
      assignedAt: json['assigned_at']?.toString(),
      pickedAt: json['picked_at']?.toString(),
      deliveredAt: json['delivered_at']?.toString(),
      canceledAt: json['canceled_at']?.toString(),
      completedAt: json['completed_at']?.toString(),
      qty: json['qty'] as int? ?? 1,
      weight: _parseDouble(json['weight']),
      category: json['category']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      transactionId: json['transaction_id']?.toString(),
      paymentStatus: json['payment_status']?.toString() ?? 'unpaid',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      pickupPerson: json['pickup_person']?.toString() ?? '',
      deliveryPerson: json['delivery_person']?.toString() ?? '',
      deliveryTime: json['delivery_time']?.toString() ?? '0',
      deliveryDistance: json['delivery_distance']?.toString() ?? '0',
      deliveryCharges:
          _parseDouble(json['delivery_charges'] ?? json['sub_total']),
      driverTip:
          json['driver_tip'] != null ? _parseDouble(json['driver_tip']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'driver_id': driverId,
      'vehicle_id': vehicleId,
      'pickup_address': pickupAddress,
      'delivery_address': deliveryAddress,
      'sub_total': subTotal,
      'total': total,
      'status': status,
      'created_at': createdAt,
      'delivery_charges': deliveryCharges,
      'driver_tip': driverTip,
    };
  }
}

// ==================== HELPER FUNCTION ====================
double _parseDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) {
    return 
    
    
    double.tryParse(value.replaceAll(r'$', '').trim()) ?? 0.0;
  }
  return 0.0;
}




