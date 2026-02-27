import 'package:dio/dio.dart' as dio;
import 'package:dio/dio.dart';
import 'package:dropper/app_modules/earning/model/earning_model.dart';
import 'package:dropper/app_modules/ride_history/view/ride_history_view.dart';
import 'package:dropper/data/data_sources/remote/api_manager.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../data/Repository/order_repo.dart';
import '../../bank_detail_view/view/bank_detail_view.dart';
import '../../home/model/new_order_model.dart';
import '../../ride_history/controller/ride_history_controller.dart';
import '../../ride_history/view/detail/rider_history_view_detail.dart';

class EarningController extends GetxController {
  NewOrder? newOrderList;

  EarningController({this.newOrderList});

  final Rx<EarningsData> earningData = EarningsData(
    availableWithdrawal: '0.0',
    thisWeekEarning: '0.0',
    thisWeekOrder: '0.0',
    thisWeekTipAmount: '0.0',
    earningsTrend: [],
    transactionHistoryOrders: [],
  ).obs;

  final RxBool isLoading = true.obs;
  final RxString selectedTimeRange = 'all'.obs;
  final RxString selectedStatus = 'all'.obs;
  final Rx<DateTime?> customStartDate = Rx<DateTime?>(null);
  final Rx<DateTime?> customEndDate = Rx<DateTime?>(null);
  final RxList<NewOrder> filteredTransactions = <NewOrder>[].obs;
  final RxList<EarningsTrend> earningsTrend = <EarningsTrend>[].obs;

  var earningHistory = <EarningsData>[].obs;
  final rideController =
      Get.put(RideController(), tag: 'rideHistoryController');
  List<NewOrder> newOrder = []; // Access RideController's newOrderList

  @override
  void onInit() {
    super.onInit();
    // fetchEarnings();
    getEarningData();
    // Get.put(
    //   RideController().getOrderHistory(),
    //   tag: 'rideHistoryController',
    // );
    // debugPrint('EarningController initialized, fetching earnings data...');
    // debugPrint('get data' +
    //     Get.put(
    //       RideController().newOrderList.toString(),
    //       tag: 'rideHistoryController',
    //     ));
    // Initialize filters
    // Ensure RideHistoryController is available
    // everAll([selectedTimeRange, selectedStatus, customStartDate, customEndDate],
    //     (_) => applyFilters());
    // getEarningData();
  }

  // getEarningData() async {
  //   isLoading.value = true;
  //   try {
  //     final response = await OrderRepository().getEarningRepo();
  //     debugPrint('Raw response: $response');

  //     final jsonData = jsonDecode(response.toString());
  //     debugPrint('Status code: ${jsonData['status_code']}');

  //     if (jsonData['status_code'] == 200) {
  //       // Add debugging for the data structure
  //       debugPrint('Data structure: ${jsonData['data']}');

  //       // Check if transaction_history_orders exists and log its structure
  //       if (jsonData['data']['transaction_history_orders'] != null) {
  //         final transactions =
  //             jsonData['data']['transaction_history_orders'] as List;
  //         debugPrint('Number of transactions: ${transactions.length}');

  //         // Log the first transaction to see its structure
  //         if (transactions.isNotEmpty) {
  //           debugPrint('First transaction structure: ${transactions[0]}');
  //         }
  //       }

  //       final earningsData = EarningsData.fromJson(jsonData['data']);
  //       debugPrint('Earnings data fetched successfully: $earningsData');

  //       // Assign to earningData observable
  //       earningData.value = earningsData;

  //       // Optionally, add to earningHistory if you want to store historical data
  //       earningHistory.assignAll([earningsData]);

  //       // Initialize filtered transactions
  //       filteredTransactions.assignAll(earningsData.transactionHistoryOrders);

  //       // Initialize earnings trend
  //       earningsTrend.assignAll(earningsData.earningsTrend);

  //       await rideController.getOrderHistory();
  //       // Ensure newOrderList is updated in RideController
  //       newOrder = rideController.newOrderList;
  //       debugPrint(
  //           'RideController newOrderList: ${rideController.newOrderList}');
  //       debugPrint('Earnings data processed successfully');
  //     } else {
  //       debugPrint('Failed to fetch earnings: ${jsonData['message']}');
  //       customSnackBar(title: jsonData['message'] ?? 'Failed to load earnings');
  //     }
  //   } on FormatException catch (e) {
  //     debugPrint('JSON Format Error: $e');
  //     customSnackBar(title: 'Invalid data format received');
  //   } on TypeError catch (e) {
  //     debugPrint('Type Error in parsing: $e');
  //     debugPrint('This usually indicates null values where non-null expected');
  //     //  customSnackBar(title: 'Data parsing error');
  //   } catch (e) {
  //     debugPrint('Error in getEarningData: $e');
  //     debugPrint('Error type: ${e.runtimeType}');
  //     customSnackBar(title: 'Error loading earnings data');
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> getEarningData() async {
    isLoading.value = true;
    try {
      final response = await OrderRepository().getEarningRepo();
      debugPrint('Raw response: $response');

      if (response == null) {
        throw Exception('Response is null');
      }

      final jsonData = jsonDecode(response.toString());
      debugPrint('Status code: ${jsonData['status_code']}');

      if (jsonData['status_code'] == 200) {
        if (jsonData['data'] == null) {
          throw Exception('Data is null in response');
        }

        debugPrint('Data structure: ${jsonData['data']}');

        // Parse earnings data
        final earningsData = EarningsData.fromJson(jsonData['data']);
        debugPrint('Earnings data parsed successfully');

        // Assign to observables
        earningData.value = earningsData;
        earningHistory.assignAll([earningsData]);

        // Initialize filtered transactions
        filteredTransactions.assignAll(earningsData.transactionHistoryOrders);
        debugPrint('Transactions count: ${filteredTransactions.length}');

        // Initialize earnings trend
        earningsTrend.assignAll(earningsData.earningsTrend);
        debugPrint('Earnings trend count: ${earningsTrend.length}');

        // Fetch order history
        await rideController.getOrderHistory();

        if (rideController.newOrderList != null) {
          newOrder = rideController.newOrderList;
          debugPrint('Orders synced: ${newOrder?.length ?? 0}');
        }

        debugPrint('✅ Earnings data loaded successfully');
      } else {
        final message = jsonData['message'] ?? 'Failed to load earnings';
        debugPrint('❌ API Error: $message');
        customSnackBar(title: message);
      }
    } on FormatException catch (e, stackTrace) {
      debugPrint('❌ JSON Format Error: $e');
      debugPrint('Stack trace: $stackTrace');
      customSnackBar(title: 'Invalid data format received');
    } on TypeError catch (e, stackTrace) {
      debugPrint('❌ Type Error: $e');
      debugPrint('Stack trace: $stackTrace');
      customSnackBar(title: 'Data parsing error');
    } catch (e, stackTrace) {
      debugPrint('❌ Error in getEarningData: $e');
      debugPrint('Error type: ${e.runtimeType}');
      debugPrint('Stack trace: $stackTrace');
      customSnackBar(title: 'Error loading earnings data');
    } finally {
      isLoading.value = false;
    }
  }
  // checkDriveerAccount() async {
  //   try {
  //     var response = await ApiManager()
  //         .requestAPI(ApiConstant.check_driver_account, method: APIMethod.get);
  //     debugPrint('...............$response');
  //     var jsonData = jsonDecode(response.toString());
  //     if (jsonData['message'] == 'Driver has no account') {
  //       Get.to(BankDetailView());
  //     } else {}
  //   } catch (e) {}
  // }

  Future<void> withDrawAmount(String amount) async {
    isLoading.value = true;
    try {
      final response = await ApiManager().requestAPI(
          ApiConstant.withdraw_available_balance,
          data: {'amount': amount.toString()});
      //  await OrderRepository().withDrawAmount(
      //   {'amount': amount.toString()}
      // );
      debugPrint('Raw response: $response');

      // Check if response is null or empty
      if (response == null || response.toString().isEmpty) {
        debugPrint('⚠️ Response is null or empty');
        // customSnackBar(
        //   // title: 'Error',
        //   title: 'No response from server. Please try again.',
        // );
        return;
      }

      final jsonData = jsonDecode(response.toString());
      debugPrint('Status code: ${jsonData['status_code']}');
      debugPrint('Message: ${jsonData['message']}');

      if (jsonData['status_code'] == 200) {
        // Success case
        debugPrint('✅ Withdrawal successful');
        customSnackBar(
          //   title: 'Success',
          title: jsonData['message'] ??
              'Withdrawal request submitted successfully',
        );

        // Refresh earning data
        await getEarningData();
      } else if (jsonData['status_code'] == 403) {
        // Pending balance case
        debugPrint('⚠️ Withdrawal restricted: ${jsonData['message']}');
        customSnackBar(
          //  title: 'Withdrawal Restricted',
          title: jsonData['message'] ??
              'Your pending balance will be available soon',
        );
      } else {
        // Other error cases
        final message = jsonData['message'] ?? 'Failed to process withdrawal';
        debugPrint('❌ API Error: $message');
        customSnackBar(
          //  title: 'Error',
          title: message,
        );
      }
    } on FormatException catch (e, stackTrace) {
      debugPrint('❌ JSON Format Error: $e');
      debugPrint('Stack trace: $stackTrace');
      // customSnackBar(
      //   // title: 'Error',
      //   title: 'Invalid response format. Please try again.',
      // );
    } on TypeError catch (e, stackTrace) {
      debugPrint('❌ Type Error: $e');
      debugPrint('Stack trace: $stackTrace');
      // customSnackBar(
      //   // title: 'Error',
      //   title: 'Data processing error. Please contact support.',
      // );
    } catch (e, stackTrace) {
      debugPrint('❌ Error in withDrawAmount: $e');
      debugPrint('Error type: ${e.runtimeType}');
      debugPrint('Stack trace: $stackTrace');
      // customSnackBar(
      //   //  title: 'Error',
      //   title: 'Unable to process withdrawal. Please try again later.',
      // );
    } finally {
      isLoading.value = false;
    }
  }

  checkDriveerAccount() async {
    try {
      var response = await ApiManager()
          .requestAPI(ApiConstant.check_driver_account, method: APIMethod.get);
      debugPrint('...............$response');
      var jsonData = jsonDecode(response.toString());
      if (jsonData['message'] == 'Driver has no account') {
        Get.to(BankDetailView());
      } else {}
    } catch (e) {}
  }

  // Future<void> fetchEarnings() async {
  //   isLoading.value = true;
  //   try {
  //     await Future.delayed(const Duration(seconds: 1));
  //     earningData.value = EarningModel(
  //       totalEarnings: 1234.56,
  //       todayEarnings: 123.45,
  //       weekEarnings: 567.89,
  //       monthEarnings: 890.12,
  //       transactions: List.generate(
  //         4,

  //           id: 'txn_${1000 + index}',
  //           amount: (index + 1) * 12.50,
  //           date: DateTime.now().subtract(Duration(days: index)),
  //           orderId: 'order_${1000 + index}',
  //           customerName: 'Customer ${index + 1}',
  //           status: index % 3 == 0 ? 'Completed' : 'Pending',
  //           // Add transaction types:
  //           // Every third transaction is a ride, others are regular earnings
  //           type: index % 3 == 0 ? 'ride' : 'earning',
  //           // For ride transactions, add an associated ride ID
  //           associatedRideId: index % 3 == 0 ? 'R${1000 + index}' : null,
  //         ),
  //       ),
  //     );
  //     applyFilters(); // Initialize filtered list
  //   } catch (e) {
  //     Get.snackbar(
  //       'error'.tr,
  //       'failed_to_load_earnings'.tr,
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red.withOpacity(0.7),
  //       colorText: Colors.white,
  //     );
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  // void applyFilters() {
  //   final now = DateTime.now();
  //   var transactions = earningData.value.transactions;
  //
  //   // Apply time range filter
  //   switch (selectedTimeRange.value) {
  //     case 'today':
  //       transactions = transactions
  //           .where((t) =>
  //               t.date.day == now.day &&
  //               t.date.month == now.month &&
  //               t.date.year == now.year)
  //           .toList();
  //       break;
  //     case 'week':
  //       transactions = transactions
  //           .where((t) => now.difference(t.date).inDays <= 7)
  //           .toList();
  //       break;
  //     case 'month':
  //       transactions = transactions
  //           .where((t) => t.date.month == now.month && t.date.year == now.year)
  //           .toList();
  //       break;
  //     case 'custom':
  //       if (customStartDate.value != null && customEndDate.value != null) {
  //         transactions = transactions
  //             .where((t) =>
  //                 t.date.isAfter(
  //                     customStartDate.value!.subtract(Duration(days: 1))) &&
  //                 t.date.isBefore(customEndDate.value!.add(Duration(days: 1))))
  //             .toList();
  //       }
  //       break;
  //     default:
  //       break; // 'all' shows all transactions
  //   }
  //
  //   // Apply status filter
  //   if (selectedStatus.value != 'all') {
  //     transactions = transactions
  //         .where((t) =>
  //             t.status.toLowerCase() == selectedStatus.value.toLowerCase())
  //         .toList();
  //   }
  //
  //   filteredTransactions.assignAll(transactions);
  // }

  void resetFilters() {
    selectedTimeRange.value = 'all';
    selectedStatus.value = 'all';
    customStartDate.value = null;
    customEndDate.value = null;
  }

// Navigation modes for transaction details

  // Enhanced navigation method - navigate ONLY to RideDetailsView with the same ID
  void navigateToDetail(NewOrder transaction, {dynamic mode}) {
    debugPrint('Navigating to details for transaction ID: ${transaction.id}');

    newOrderList = newOrder.firstWhereOrNull((e) => e.id == transaction.id);

// Navigate to RideDetailsView with proper error handling
    if (newOrderList != null) {
      Get.to(
        () => RideDetailsView(
          ride: newOrderList,
          // key: const ValueKey('earningController'),
        ),
      );
    } else {
      // Handle case when no matching ride is found
      customSnackBar(title: 'No ride found for this transaction');
      debugPrint(
          'No matching ride found for transaction ID: ${transaction.id}');
    }
    // Extract a ride ID from the transaction
    //  String? rideId = _extractRideIdFromTransaction(transaction);

    // if (rideId != null && rideId.isNotEmpty) {
    //   try {
    //     // Create a temporary ride with realistic location details
    //     // This avoids dependency issues between controllers
    //
    //     // Generate realistic addresses and map coordinates based on transaction data
    //     // final Map<String, dynamic> pickupData =
    //     //     _getPickupLocationData(transaction);
    //     // final Map<String, dynamic> dropoffData =
    //     //     // _getDropoffLocationData(transaction);
    //
    //     // Create pickup and dropoff location strings
    //     //final String pickupAddress = pickupData['address'] as String;
    //     // final String dropoffAddress = dropoffData['address'] as String;
    //     //
    //     // // Extract coordinates for mapping
    //     // final double pickupLat = pickupData['latitude'] as double;
    //     // final double pickupLng = pickupData['longitude'] as double;
    //     // final double dropoffLat = dropoffData['latitude'] as double;
    //     // final double dropoffLng = dropoffData['longitude'] as double;
    //
    //     // Generate a unique tag for this navigation instance
    //     final String uniqueTag =
    //         DateTime.now().millisecondsSinceEpoch.toString();
    //
    //     // Always navigate to RideDetailsView with the ride data
    //     // The RideDetailsView will handle loading the full details
    //     // newOrderList = Get.put(RideController()).newOrderList as NewOrder?;
    //
    //     // Assuming RideDetailsView expects a ride object
    //     // Replace with your actual ride object creation logic
    //
    //     // Navigate to RideDetailsView with the ride ID
    //     // Get.to(
    //     //   () => RideDetailsView(
    //     //     ride: result.isNotEmpty ? result.first : null,
    //     //     key: ValueKey('earningController'),
    //     //   ),
    //     //   preventDuplicates: false,
    //     //   id: 1, // Use a specific ID to avoid conflicts
    //     // );
    //
    //     // if (matchingOrder != null) {
    //     //   Get.to(
    //     //     () => RideDetailsView(
    //     //       ride: matchingOrder,
    //     //       key: ValueKey('earningController'),
    //     //     ),
    //     //   );
    //     // }
    //   } catch (e) {
    //     // In case of error, show an error message
    //     debugPrint('Error navigating to ride details: $e');
    //     Get.snackbar(
    //       'Error',
    //       'Could not open ride details. Please try again.',
    //       snackPosition: SnackPosition.BOTTOM,
    //       backgroundColor: Colors.red.shade100,
    //       colorText: Colors.red.shade900,
    //     );
    //   }
    // } else {
    //   // No ride ID found, show an error message
    //   debugPrint('No ride ID found for transaction');
    //   Get.snackbar(
    //     'Notice',
    //     'This transaction is not linked to any ride.',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    // }
  }

  // Helper method to extract a ride ID from a transaction
  String? _extractRideIdFromTransaction(TransactionHistoryOrder transaction) {
    // If there's an associated ride ID, use that directly
    return transaction.id.toString();

    // If the transaction ID follows a pattern that can be converted to a ride ID
    //if (transaction.id.startsWith('txn_')) {
    // Convert "txn_1001" to "R1001"
    // return 'R' + transaction.id.substring(4);
    //}

    // No valid ride ID could be extracted
    // return null;
  }

  // Future<void> exportEarningsAsPdf() async {
  //   isLoading.value = true;
  //   try {
  //     final pdfFile = await PdfGenerator.generateEarningsPdf(
  //       earningData.value,
  //       transactions: filteredTransactions,
  //     );
  //     await Share.shareXFiles([XFile(pdfFile.path)],
  //         subject: 'Earnings Report');
  //     Get.snackbar(
  //       'export_success'.tr,
  //       'earnings_exported'.tr,
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.green.withOpacity(0.8),
  //       colorText: Colors.white,
  //     );
  //   } catch (e) {
  //     Get.snackbar(
  //       'error'.tr,
  //       'failed_to_export'.tr,
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red.withOpacity(0.7),
  //       colorText: Colors.white,
  //     );
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  /// earning History related
  var seletedMode = 'Daily'.obs;

  updateMode(String val) {
    seletedMode.value = val;
    if (seletedMode.value == 'Monthly') {
      updateYearMonthWeek(
          month: DateFormat('yyyy-MM-dd').format(
            DateTime.now(),
          ),
          year: '',
          start: '',
          end: '');
      // firstLoadInvoice();
    } else if (seletedMode.value == 'Weekly') {
      updateYearMonthWeek(month: '', year: '', start: '', end: '');
      // firstLoadInvoice();
    } else if (seletedMode.value == 'Yearly') {
      updateYearMonthWeek(
          month: '',
          year: DateFormat('yyyy-MM-dd').format(
            DateTime.now(),
          ),
          start: '',
          end: '');
      // firstLoadInvoice();
    } else if (seletedMode.value == 'Daily') {
      updateYearMonthWeek(month: '', year: '', start: '', end: '');

      // firstLoadInvoice();
    } else {
      updateYearMonthWeek(
          month: '', year: '', start: startDate.value, end: endDate.value);
      // firstLoadInvoice();
    }
    update();
  }

  var startDate = ''.obs;
  var endDate = ''.obs;

  updateStartEndDate({String start = '', String end = ''}) {
    startDate.value = start;
    endDate.value = end;
    update();
  }

  var providerInvoices = [].obs;
  var pdfLink = ''.obs;
  var progress = 0.0.obs;

  // Track if the PDF was downloaded here.
  var didDownloadPDF = false.obs;
  var fileName = '/takeHair_bills.pdf';

  // Show the progress status to the user.
  var progressString = ''.obs;

  void updateProgress(done, total) {
    print('done $done total $total');
    progress.value = done / total;
    if (progress.value >= 1) {
      progressString.value = '✅ ${'dowloadFinished'.tr}';
      didDownloadPDF(true);
    } else {
      progressString.value = '${'downloadProgress'.tr} ' +
          (-(progress.value * 100.floor())).toStringAsFixed(0) +
          '% ${'done'.tr}.';
    }
    update();
  }

  Future download(String url, String savePath) async {
    print('donwload url $url');
    print('donwload path $savePath');
    var status = await Permission.storage.status;
    if (status.isGranted) {
      // try {
      var response = await dio.Dio().download(
        url,
        savePath,
        onReceiveProgress: updateProgress,
        options: Options(
            responseType: ResponseType.bytes,
            followRedirects: false,
            validateStatus: (status) {
              return status! < 500;
            }),
      );
      print('${response.statusMessage}');
      customSnackBar(title: progressString.value);
      // // var json=jsonDecode(File();
      // print('response ${json}');
      // var file = File(savePath).openSync(mode: FileMode.write);
      // file.writeFromSync(File(response.data).readAsBytesSync());
      // await file.close();
      // print('this is file ${file.path}');
      // progressString.value = '';
      // Here, you're catching an error and printing it. For production
      // apps, you should display the warning to the user and give them a
      // way to restart the download.
      // } catch (e) {
      //   print(e);
      // }
    } else {
      await Permission.storage.request();
    }
  }

  var isLoadMoreRunning = false.obs;

  // final _baseUrl = ApiConstant.base_url + ApiConstant.order_history_url;
  var isFirstLoadRunning = false.obs;
  var ordersList = [].obs;
  var page = 1.obs;
  var lastPage = 0.obs;
  var monthDate = ''.obs;
  var yearDate = ''.obs;

  updateYearMonthWeek({
    String month = '',
    String year = '',
    String start = '',
    String end = '',
  }) {
    monthDate.value = month;
    yearDate.value = year;
    startDate.value = start;
    endDate.value = end;
    update();
  }

  // Convenience method to navigate directly to ride history
  void navigateToRideHistory() {
    debugPrint('Navigating directly to ride history screen');
    Get.to(() => RideHistoryView());
  }

// Unused methods removed
}

// Helper class that extends Ride with map coordinates
// MapRide class has been moved to ride_history_model.dart

// Helper methods for location data and calculations
Map<String, dynamic> _getPickupLocationData(
    TransactionHistoryOrder transaction) {
  // Generate realistic pickup address with coordinates
  final List<Map<String, dynamic>> locations = [
    {
      'name': 'Pizza Express',
      'street': 'Main Street',
      'number': 120,
      'latitude': 37.7749,
      'longitude': -122.4194
    },
    {
      'name': 'Burger Palace',
      'street': 'Oak Avenue',
      'number': 140,
      'latitude': 37.7833,
      'longitude': -122.4167
    },
    {
      'name': 'Thai Delight',
      'street': 'Pine Road',
      'number': 160,
      'latitude': 37.7694,
      'longitude': -122.4862
    },
    {
      'name': 'Sushi Master',
      'street': 'Maple Boulevard',
      'number': 180,
      'latitude': 37.7835,
      'longitude': -122.4096
    },
    {
      'name': 'Green Salad Bar',
      'street': 'Cedar Lane',
      'number': 200,
      'latitude': 37.7699,
      'longitude': -122.4661
    },
    {
      'name': 'Mexican Grill',
      'street': 'Willow Drive',
      'number': 220,
      'latitude': 37.7765,
      'longitude': -122.4506
    },
  ];

  // Use deterministic selection to ensure consistency
  final int index =
      int.tryParse(transaction.id.toString())?.remainder(locations.length) ?? 0;
  final location = locations[index];

  return {
    'address':
        '${location['name']}, ${location['number']} ${location['street']}',
    'latitude': location['latitude'],
    'longitude': location['longitude'],
  };
}

// Map<String, dynamic> _getDropoffLocationData(TransactionHistoryOrder transaction) {
//   // First, get the pickup data to calculate relative positions
//   final Map<String, dynamic> pickupData = _getPickupLocationData(transaction);
//   final double pickupLat = pickupData['latitude'] as double;
//   final double pickupLng = pickupData['longitude'] as double;
//
//   // Generate dropoff addresses with coordinates precisely 5-10 km away from pickup
//   // We'll use offsets that create distances in our target range
//   // 0.045 degrees latitude = ~5km, 0.09 degrees latitude = ~10km
//   // 0.06 degrees longitude = ~5km at this latitude, 0.12 degrees longitude = ~10km
//   // final List<Map<String, dynamic>> locations = [
//   //   {
//   //     'area': 'Downtown',
//   //     'street': 'Market Street',
//   //     'number': 225,
//   //     'latitude': pickupLat + 0.05, // ~5.5km north
//   //     'longitude': pickupLng + 0.05 // ~5.5km east (combined ~7.8km diagonal)
//   //   },
//   //   {
//   //     'area': 'Westside',
//   //     'street': 'Park Avenue',
//   //     'number': 250,
//   //     'latitude': pickupLat - 0.05, // ~5.5km south
//   //     'longitude': pickupLng + 0.06 // ~6.7km east (combined ~8.7km diagonal)
//   //   },
//   //   {
//   //     'area': 'North Heights',
//   //     'street': 'Forest Road',
//   //     'number': 275,
//   //     'latitude': pickupLat + 0.06, // ~6.7km north
//   //     'longitude': pickupLng - 0.05 // ~5.5km west (combined ~8.7km diagonal)
//   //   },
//   //   {
//   //     'area': 'East Village',
//   //     'street': 'Lake Boulevard',
//   //     'number': 300,
//   //     'latitude': pickupLat + 0.04, // ~4.4km north
//   //     'longitude': pickupLng + 0.07 // ~7.8km east (combined ~9.0km diagonal)
//   //   },
//   //   {
//   //     'area': 'Southpark',
//   //     'street': 'Hill Lane',
//   //     'number': 325,
//   //     'latitude': pickupLat - 0.06, // ~6.7km south
//   //     'longitude': pickupLng - 0.05 // ~5.5km west (combined ~8.7km diagonal)
//   //   },
//   //   {
//   //     'area': 'Lakefront',
//   //     'street': 'Valley Drive',
//   //     'number': 350,
//   //     'latitude': pickupLat + 0.03, // ~3.3km north
//   //     'longitude': pickupLng - 0.07 // ~7.8km west (combined ~8.5km diagonal)
//   //   },
//   // ];
//
//   // Use a different deterministic selection to ensure consistency
//   final int index =
//       transaction.customerName.hashCode.abs().remainder(locations.length);
//   final location = locations[index];
//
//   return {
//     'address':
//         '${location['number']} ${location['street']}, ${location['area']}, ${transaction.}',
//     'latitude': location['latitude'],
//     'longitude': location['longitude'],
//   };
// }

// Calculate approximate distance between two points in kilometers
double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
  // Simple straight-line distance calculation using the Haversine formula
  // In a real app, you'd use a more sophisticated algorithm or Google Maps API
  const double earthRadius = 6371.0; // km

  // Convert to radians
  final dLat = _toRadians(lat2 - lat1);
  final dLon = _toRadians(lon2 - lon1);

  final a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_toRadians(lat1)) *
          cos(_toRadians(lat2)) *
          sin(dLon / 2) *
          sin(dLon / 2);

  final c = 2 * atan2(sqrt(a), sqrt(1 - a));
  final distance = earthRadius * c; // in kilometers

  // Ensure distance is within 5-10 km range (debug check)
  if (distance < 5.0 || distance > 10.0) {
    debugPrint(
        'WARNING: Distance between pickup and dropoff is ${distance.toStringAsFixed(1)} km, outside the 5-10 km range');
  } else {
    debugPrint(
        'Distance between pickup and dropoff is ${distance.toStringAsFixed(1)} km');
  }

  return double.parse(
      distance.toStringAsFixed(1)); // return km with 1 decimal place
}

double _toRadians(double degrees) {
  return degrees * pi / 180;
}

// Estimate duration based on transaction amount
int _estimateDuration(double amount) {
  // Simple estimate: $1 = ~1 minute of ride time, with a minimum of 10 minutes
  return max(10, (amount / 1.0).round());
}
