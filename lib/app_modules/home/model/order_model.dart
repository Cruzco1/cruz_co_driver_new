class Order {
  final String id;
  final String storeName;
  final String totalAmount;
  final int shoppersCount;
  final double distance;
  final int itemCount;
  final int unitCount;
  final String address;
  final double latitude;
  final double longitude;
  final String customerName;
  final String estimatedTime;
  final String orderStatus;
  final double dropoffLatitude;
  final double dropoffLongitude;
  final String dropoffAddress;
  final String? iconPath; // Add this field for the custom icon path

  Order({
    required this.id,
    required this.storeName,
    required this.totalAmount,
    required this.shoppersCount,
    required this.distance,
    required this.itemCount,
    required this.unitCount,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.customerName,
    required this.estimatedTime,
    required this.orderStatus,
    required this.dropoffLatitude,
    required this.dropoffLongitude,
    required this.dropoffAddress,
    this.iconPath,
  });
}