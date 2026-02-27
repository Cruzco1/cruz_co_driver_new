import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../data/Repository/order_repo.dart';
import '../../../utils/Widgets/premissioin_helper.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../earning/model/earning_model.dart';
import '../../home/model/new_order_model.dart';
import '../model/ride_history_model.dart';

class RideController extends GetxController {
  var rideHistory = <Ride>[].obs;
  var filteredRides = <Ride>[].obs;
  final selectedRideId = RxString('');
  var isLoading = true.obs;

  // Store related transactions for each ride
  final rideTransactions = <String, Transaction>{}.obs;
  RxList<NewOrder> newOrderList = <NewOrder>[].obs;

  // Constructor that can accept an optional rideId parameter
  RideController({String? rideId}) {
    if (rideId != null && rideId.isNotEmpty) {
      selectedRideId.value = rideId;
    }

    // Load transaction info
    // loadTransactions();
  }

  // Load transactions from EarningController and map them to rides
  // void loadTransactions() {
  //   try {
  //     final earningController = Get.find<EarningController>();
  //     final transactions = earningController.earningData.value.transactions;
  //
  //     for (var transaction in transactions) {
  //       if (transaction.associatedRideId != null &&
  //           transaction.associatedRideId!.isNotEmpty) {
  //         rideTransactions[transaction.associatedRideId!] = transaction;
  //       }
  //     }
  //
  //     debugPrint('Loaded ${rideTransactions.length} transactions for rides');
  //   } catch (e) {
  //     debugPrint('Error loading transactions: $e');
  //     // Optional: If EarningController is not found, create some sample transactions
  //     _createSampleTransactions();
  //   }
  // }

  // Create sample transactions for sample rides if EarningController is not available
  void _createSampleTransactions() {
    rideTransactions['R1000'] = Transaction(
      id: 'txn_1000',
      amount: 18.75,
      date: DateTime.now().subtract(Duration(hours: 5)),
      orderId: 'order_1000',
      customerName: 'John Customer',
      status: 'Completed',
      type: 'ride',
      associatedRideId: 'R1000',
    );

    rideTransactions['R1001'] = Transaction(
      id: 'txn_1001',
      amount: 22.50,
      date: DateTime.now().subtract(Duration(hours: 8)),
      orderId: 'order_1001',
      customerName: 'Sarah Customer',
      status: 'Completed',
      type: 'ride',
      associatedRideId: 'R1001',
    );

    rideTransactions['R1002'] = Transaction(
      id: 'txn_1002',
      amount: 15.25,
      date: DateTime.now().subtract(Duration(hours: 12)),
      orderId: 'order_1002',
      customerName: 'Mike Johnson',
      status: 'Completed',
      type: 'ride',
      associatedRideId: 'R1002',
    );

    rideTransactions['R1003'] = Transaction(
      id: 'txn_1003',
      amount: 19.85,
      date: DateTime.now().subtract(Duration(days: 1, hours: 3)),
      orderId: 'order_1003',
      customerName: 'Emily Rogers',
      status: 'Completed',
      type: 'ride',
      associatedRideId: 'R1003',
    );

    debugPrint('Created sample transactions for rides');
  }

  // Synchronize the fare amounts between rides and their associated transactions
  void synchronizeFares() {
    for (var i = 0; i < rideHistory.length; i++) {
      var ride = rideHistory[i];

      if (rideTransactions.containsKey(ride.id)) {
        // Create a new ride with the fare matching the transaction amount
        var transaction = rideTransactions[ride.id]!;

        // Create new ride with synchronized fare
        var updatedRide = Ride(
          tip: ride.tip,
          id: ride.id,
          pickupLocation: ride.pickupLocation,
          dropoffLocation: ride.dropoffLocation,
          dateTime: ride.dateTime,
          fare: transaction.amount,
          // Use the transaction amount
          driverName: ride.driverName,
          distance: ride.distance,
          duration: ride.duration,
          paymentMethod: ride.paymentMethod,
          vehicleType: ride.vehicleType,
          rating: ride.rating,
          deliveryFee: ride.deliveryFee ?? 3.50,
        );

        // Replace the ride in the list
        rideHistory[i] = updatedRide;

        debugPrint(
            'Synchronized fare for ride ${ride.id}: ${ride.fare} → ${transaction.amount}');
      }
    }

    // Update filtered rides to reflect the changes
    if (selectedRideId.value.isNotEmpty) {
      filterRidesByID(selectedRideId.value);
    } else {
      filteredRides.assignAll(rideHistory);
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Sample data - replace with your API call or data source
    //fetchRideHistory();
    getOrderHistory();
    // Wait for transactions to be loaded before synchronizing fares
    Future.microtask(() {
      // Ensure we synchronize prices between transactions and rides
      //synchronizeFares();

      // Now filter the rides if needed
      // if (selectedRideId.value.isNotEmpty) {
      //   debugPrint('onInit: Filtering by rideId: ${selectedRideId.value}');
      //   filterRidesByID(selectedRideId.value);
      // } else {
      //   // If no ID is provided, show all rides
      //   debugPrint('onInit: No filter, showing all rides');
      //   filteredRides.assignAll(rideHistory);
      // }
    });
  }

  Future<void> getOrderHistory() async {
    isLoading.value = true; // Start loading
    final LatLng? latLng = await PermissionHelper.getCurrentLocationIfPermitted(
      onError: (msg) => customSnackBar(title: msg),
    );

    if (latLng == null) {
      debugPrint('Location not available or permission denied');
      Get.snackbar('Error', 'Unable to fetch location for order history',
          snackPosition: SnackPosition.BOTTOM);
      isLoading.value = false; // Stop loading
      return;
    }

    final data = {
      "lat": latLng.latitude.toString(),
      "lng": latLng.longitude.toString(),
    //  'id':'2'
    };

    try {
      final response = await OrderRepository().getOrderHistoryRepo(data);
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.toString());
        if (jsonData['status_code'] == 200) {
          final result = jsonData['data']
              .map<NewOrder>((e) => NewOrder.fromJson(e))
              .toList();
          newOrderList.assignAll(result);
          newOrderList.refresh(); // Ensure UI updates
          debugPrint(
              'Fetched ${newOrderList.length} order history records successfully');
          debugPrint(
              'newOrderList IDs: ${newOrderList.map((e) => e.id).toList()}');

          // Apply filtering if rideId is provided
          // if (selectedRideId.value.isNotEmpty) {
          //   filterOrdersByID(selectedRideId.value);
          // }
        } else {
          debugPrint('Failed to fetch order history: ${jsonData['message']}');
          Get.snackbar('Error', 'Failed to fetch order history',
              snackPosition: SnackPosition.BOTTOM);
        }
      } else {
        debugPrint('Failed to fetch order history: ${response.statusText}');
        Get.snackbar('Error', 'Failed to fetch order history',
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e,stack) {
      debugPrint('Error fetching order history: $e');
      Get.snackbar('Error', 'Failed to fetch order history: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false; // Stop loading
    }
  }
  // Future<void> getOrderHistory() async {
  //   isLoading.value = true;
  //
  //   try {
  //     final LatLng? latLng = await PermissionHelper.getCurrentLocationIfPermitted(
  //       onError: (msg) => customSnackBar(title: msg),
  //     );
  //
  //     if (latLng == null) {
  //       debugPrint('Location not available or permission denied');
  //       Get.snackbar(
  //         'Error',
  //         'Unable to fetch location for order history',
  //         snackPosition: SnackPosition.BOTTOM,
  //       );
  //       return;
  //     }
  //
  //     final data = {
  //       "lat": latLng.latitude.toString(),
  //       "lng": latLng.longitude.toString(),
  //      // "id": "2",
  //     };
  //
  //     final response = await OrderRepository().getOrderHistoryRepo(data);
  //
  //     debugPrint('Response Status Code: ${response.statusCode}');
  //
  //     if (response.statusCode == 200) {
  //       // Since your response contains the JSON data, let's try to access it differently
  //       try {
  //         // Method 1: Try to cast response directly to Map
  //         Map<String, dynamic>? jsonData;
  //
  //         // Check if the response object can be converted to Map
  //         try {
  //           final responseMap = response as dynamic;
  //           if (responseMap != null && responseMap is Map) {
  //             jsonData = Map<String, dynamic>.from(responseMap);
  //           }
  //         } catch (e) {
  //           debugPrint('Direct casting failed: $e');
  //         }
  //
  //         // Method 2: If direct casting fails, parse from string
  //         if (jsonData == null) {
  //           final responseStr = response.toString();
  //           debugPrint('Full Response String: $responseStr');
  //
  //           // Find the JSON part in the string (starts with first {)
  //           final startIndex = responseStr.indexOf('{');
  //           if (startIndex >= 0) {
  //             final jsonStr = responseStr.substring(startIndex);
  //             // Remove any trailing characters that might not be JSON
  //             final lastBraceIndex = jsonStr.lastIndexOf('}');
  //             if (lastBraceIndex >= 0) {
  //               final cleanJsonStr = jsonStr.substring(0, lastBraceIndex + 1);
  //               jsonData = json.decode(cleanJsonStr);
  //             }
  //           }
  //         }
  //
  //         if (jsonData == null) {
  //           throw Exception('Could not parse response data');
  //         }
  //
  //         debugPrint('Parsed JSON Data: $jsonData');
  //
  //         // Process the response
  //         if (jsonData.containsKey('original')) {
  //           final original = jsonData['original'] as Map<String, dynamic>?;
  //
  //           if (original != null && original['status_code'] == 200) {
  //             final List<dynamic> dataList = original['data'] as List<dynamic>? ?? [];
  //
  //             if (dataList.isNotEmpty) {
  //               final List<NewOrder> result = dataList
  //                   .map((e) => NewOrder.fromJson(e as Map<String, dynamic>))
  //                   .toList();
  //
  //               newOrderList.assignAll(result);
  //               newOrderList.refresh();
  //
  //               debugPrint('✅ Fetched ${newOrderList.length} orders successfully');
  //               debugPrint('Order IDs: ${newOrderList.map((e) => e.id).toList()}');
  //
  //             } else {
  //               debugPrint('📋 No order history found');
  //               newOrderList.clear();
  //             }
  //           } else {
  //             final msg = original?['message']?.toString() ?? 'Failed to fetch order history';
  //             debugPrint('❌ API Error: $msg');
  //             Get.snackbar('Error', msg, snackPosition: SnackPosition.BOTTOM);
  //           }
  //         } else {
  //           debugPrint('❌ Unexpected response structure');
  //           Get.snackbar('Error', 'Unexpected response format', snackPosition: SnackPosition.BOTTOM);
  //         }
  //
  //       } catch (e) {
  //         debugPrint('🔥 Error processing response: $e');
  //         Get.snackbar('Error', 'Failed to process response', snackPosition: SnackPosition.BOTTOM);
  //       }
  //     } else {
  //       debugPrint('❌ Failed with status: ${response.statusCode}');
  //       Get.snackbar('Error', 'Server error: ${response.statusCode}', snackPosition: SnackPosition.BOTTOM);
  //     }
  //   } catch (e, stack) {
  //     debugPrint('🔥 Error fetching order history: $e');
  //     debugPrintStack(stackTrace: stack);
  //     Get.snackbar('Error', 'Network error occurred', snackPosition: SnackPosition.BOTTOM);
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }



  void filterOrdersByID(String rideId) {
    debugPrint('Filtering orders by ID: $rideId');
    if (rideId.isEmpty) {
      newOrderList.assignAll(newOrderList);
      debugPrint('No ID provided, showing all ${newOrderList.length} orders');
    } else {
      selectedRideId.value = rideId;
      var exactMatches =
          newOrderList.where((order) => order.id.toString() == rideId).toList();
      debugPrint('Found ${exactMatches.length} orders matching ID: $rideId');

      if (exactMatches.isNotEmpty) {
        newOrderList.assignAll(exactMatches);
      } else {
        newOrderList.clear();
        Get.snackbar(
          'No Matching Orders',
          'Could not find any order matching ID: $rideId',
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 3),
        );
      }
      newOrderList.refresh(); // Ensure UI updates
    }
  }

  void clearFilters() {
    selectedRideId.value = '';
    getOrderHistory();
  }

  void fetchRideHistory() {
    // Simulated API call - in a real app, you would fetch from your backend
    // Clear existing data first
    rideHistory.clear();

    // Add sample data - adding rides that match the IDs from EarningController
    rideHistory.addAll([
      // Add sample rides with IDs that match the transaction IDs format (R1000, R1001, etc.)
      Ride(
        id: 'R1000',
        pickupLocation: '555 Broadway, New York, NY',
        dropoffLocation: '789 5th Avenue, New York, NY',
        dateTime: DateTime.now().subtract(Duration(hours: 5)),
        fare: 18.75,
        driverName: 'Alex Johnson',
        distance: 2.8,
        duration: 12,
        paymentMethod: 'Card',
        vehicleType: 'Compact',
        rating: 5.0,
        deliveryFee: 2.00,
      ),
      Ride(
        id: 'R1001',
        pickupLocation: '123 Central Park West, New York, NY',
        dropoffLocation: '456 Madison Ave, New York, NY',
        dateTime: DateTime.now().subtract(Duration(hours: 8)),
        fare: 22.50,
        driverName: 'Maria Rodriguez',
        distance: 3.5,
        duration: 18,
        paymentMethod: 'Card',
        vehicleType: 'Premium',
        rating: 4.9,
        deliveryFee: 3.50,
      ),
      Ride(
        id: 'R1002',
        pickupLocation: '789 Lexington Ave, New York, NY',
        dropoffLocation: '321 Park Ave, New York, NY',
        dateTime: DateTime.now().subtract(Duration(hours: 12)),
        fare: 15.25,
        driverName: 'James Wilson',
        distance: 2.2,
        duration: 14,
        paymentMethod: 'Cash',
        vehicleType: 'Economy',
        rating: 4.7,
        deliveryFee: 2.25,
      ),
      Ride(
        id: 'R1003',
        pickupLocation: '555 Times Square, New York, NY',
        dropoffLocation: '123 Grand Central, New York, NY',
        dateTime: DateTime.now().subtract(Duration(days: 1, hours: 3)),
        fare: 19.85,
        driverName: 'Sarah Miller',
        distance: 2.9,
        duration: 17,
        paymentMethod: 'Card',
        vehicleType: 'SUV',
        rating: 4.8,
        deliveryFee: 2.75,
      ),
      // Removed R001, R002, and R003 rides to match the number of transactions in the EarningController
      // Now we have 4 rides (R1000, R1001, R1002, R1003) which matches the 4 transactions
    ]);

    // Initialize filtered rides with all rides
    filteredRides.assignAll(rideHistory);
  }

  // Filter rides by a specific ID
  void filterRidesByID(String rideId) {
    debugPrint('Filtering rides by ID: $rideId');
    debugPrint(
        'Available ride IDs: ${rideHistory.map((r) => r.id).join(", ")}');

    if (rideId.isEmpty) {
      // If no ID is provided, show all rides
      filteredRides.assignAll(rideHistory);
      debugPrint('No ID provided, showing all ${rideHistory.length} rides');
    } else {
      // Store the selected ID for UI display
      selectedRideId.value = rideId;

      // Filter rides by exact ID match
      var exactMatches =
          rideHistory.where((ride) => ride.id == rideId).toList();
      debugPrint('Found ${exactMatches.length} rides matching ID: $rideId');

      if (exactMatches.isNotEmpty) {
        // If exact matches found, only show those
        filteredRides.assignAll(exactMatches);
        debugPrint('Showing ${filteredRides.length} rides after filter');

        // We removed the automatic navigation to the detail view
        // to prevent navigation conflicts when coming from other screens
      } else {
        // If no exact matches, try partial matching (e.g., if ID contains part of the search term)
        var partialMatches = rideHistory
            .where(
                (ride) => ride.id.toLowerCase().contains(rideId.toLowerCase()))
            .toList();

        if (partialMatches.isNotEmpty) {
          filteredRides.assignAll(partialMatches);
        } else {
          // Only show message if no rides match at all
          filteredRides.clear(); // Show empty state instead of all rides
          Get.snackbar(
            'No Matching Rides',
            'Could not find any ride matching ID: $rideId',
            snackPosition: SnackPosition.BOTTOM,
            duration: Duration(seconds: 3),
          );
        }
      }
    }
  }

  // Clear filters and show all rides
  // void clearFilters() {
  //   selectedRideId.value = '';
  //   filteredRides.assignAll(rideHistory);
  // }
}
