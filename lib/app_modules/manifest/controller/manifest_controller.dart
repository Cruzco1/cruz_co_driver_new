import 'dart:async';
import 'package:dropper/app_modules/manifest/model/manifest_model.dart';
import 'package:dropper/app_modules/order_details/controller/order_details_controller.dart';
import 'package:dropper/data/Repository/order_repo.dart' show OrderRepository;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../Utils/app_imports/app_imports.dart';
import '../../../utils/Widgets/premissioin_helper.dart';
import '../../home/model/new_order_model.dart' as home;

class ManifestController extends GetxController {
  // Observable list of manifest items
  final RxList<ManifestItem> manifestItems = <ManifestItem>[].obs;

  // Loading indicator
  final RxBool isLoading = false.obs;

  // Current date for filtering
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  // Drop-off and confirm flags
  final RxBool _isDropOff = false.obs;
  final RxBool _isConfirm = false.obs;

  // Map height
  var mapHeight = (Get.height * 0.65).obs;

  Timer? _refreshTimer;
  bool _isDisposed = false;
  bool _isFetching = false; // Prevent concurrent fetches

  @override
  void onInit() {
    super.onInit();
    _isDisposed = false;
    
    // Don't fetch here, let the view handle initial fetch
    debugPrint('🔵 ManifestController initialized');
    
    // Start periodic refresh after initial load
    Future.delayed(const Duration(seconds: 2), () {
      if (!_isDisposed) {
        _startPeriodicRefresh();
      }
    });
  }

  @override
  void onClose() {
    _isDisposed = true;
    _refreshTimer?.cancel();
    super.onClose();
  }

  // Start periodic refresh
  void _startPeriodicRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (!_isDisposed && !_isFetching) {
        debugPrint('🔄 Periodic manifest refresh...');
       // fetchManifestItems(showLoading: false);
      } else if (_isDisposed) {
        timer.cancel();
      }
    });
  }

  // Stop periodic refresh
  void stopPeriodicRefresh() {
    _refreshTimer?.cancel();
  }

  // Resume periodic refresh
  void resumePeriodicRefresh() {
    if (!_isDisposed) {
      _startPeriodicRefresh();
    }
  }

  /// Fetch manifest items - FIXED to prevent circular dependency
  // Future<void> fetchManifestItems({bool showLoading = true}) async {
  //   if (_isDisposed || _isFetching) {
  //     debugPrint('⚠️ Fetch already in progress or controller disposed');
  //     return;
  //   }
    
  //   _isFetching = true;
    
  //   if (showLoading) {
  //     isLoading.value = true;
  //   }
    
  //   try {
  //     debugPrint('🔵 Fetching manifest items...');
      
  //     // Get or create OrderDetailsController WITHOUT triggering its initialization
  //     OrderDetailsController orderController;
  //     if (Get.isRegistered<OrderDetailsController>()) {
  //       orderController = Get.find<OrderDetailsController>();
  //     } else {
  //       orderController = Get.put(OrderDetailsController(), permanent: false);
  //     }
      
  //     // Call getActiveOrder - it will update manifestItems directly
  //     await orderController.getActiveOrder();

  //     debugPrint('✅ Manifest items fetched: ${manifestItems.length} items');
      
  //   } catch (e, stackTrace) {
  //     debugPrint('❌ Error fetching manifest items: $e');
  //     debugPrint('StackTrace: $stackTrace');
      
  //     if (!_isDisposed) {
  //       customSnackBar(title: 'Failed to fetch manifest items');
  //     }
      
  //     // Clear items on error
  //     manifestItems.clear();
  //   } finally {
  //     _isFetching = false;
      
  //     if (!_isDisposed) {
  //       if (showLoading) {
  //         isLoading.value = false;
  //       }
  //       update(); // Refresh UI
  //     }
  //   }
  // }

  // Refresh manifest items (public method for manual refresh)
  Future<void> refreshManifestItems() async {
    await fetchManifestItems(showLoading: true);
  }

  // Filter items by date
  List<ManifestItem> getItemsByDate(DateTime date) {
    return manifestItems
        .where((item) =>
            item.data?.createdAt != null &&
            item.data!.createdAt!.year == date.year &&
            item.data!.createdAt!.month == date.month &&
            item.data!.createdAt!.day == date.day)
        .toList();
  }

  // Set selected date and refresh items
  void setSelectedDate(DateTime date) {
    selectedDate.value = date;
    update(); // Refresh UI to reflect filtered items
  }

  // Get count of items by status
  int getCountByStatus(String status) {
    return manifestItems
        .where(
            (item) => item.data?.status?.toLowerCase() == status.toLowerCase())
        .length;
  }

  // Get total count of items
  int get totalCount => manifestItems.length;

  // Drop-off getter and setter
  set setDropOff(bool value) {
    _isDropOff.value = value;
    if (!value) {
      update(); // Update UI when drop-off is unset
    }
  }

  bool get getDropOff => _isDropOff.value;

  // Confirm getter and setter
  set setConfirm(bool value) {
    _isConfirm.value = value;
    update(); // Update UI when confirm status changes
  }

  bool get getConfirm => _isConfirm.value;

  // ManifestController میں یہ method شامل کریں
Future<void> fetchManifestItems({bool showLoading = true}) async {
  if (showLoading) {
    isLoading(true);
  }
  
  try {
    debugPrint('🔄 Fetching manifest items...');
    
    final LatLng? currentLocation = 
        await PermissionHelper.getCurrentLocationIfPermitted(
      onError: (msg) => customSnackBar(title: msg),
    );

    if (currentLocation == null) {
      debugPrint('📍 Location not available');
      manifestItems.clear();
      return;
    }

    final response = await OrderRepository().getActiveOrderRepo({
      "lat": currentLocation.latitude.toString(),
      "lng": currentLocation.longitude.toString(),
    });

    if (response == null) {
      debugPrint('❌ No response from server');
      manifestItems.clear();
      return;
    }

    final jsonData = jsonDecode(response.toString());
    final newOrderModel = home.NewOrderModel.fromJson(jsonData);

    if (newOrderModel.statusCode == 200 && newOrderModel.data != null) {
      final List<ManifestItem> items = newOrderModel.data!
          .map((order) => ManifestItem(
                statusCode: newOrderModel.statusCode!,
                message: newOrderModel.message ?? '',
                data: order,
              ))
          .toList();

      manifestItems.value = items;
      debugPrint('✅ Loaded ${items.length} manifest items');
    } else {
      debugPrint('❌ No active orders: ${newOrderModel.message}');
      manifestItems.clear();
    }
  } catch (e, stackTrace) {
    debugPrint('❌ Error fetching manifest: $e');
    debugPrint('StackTrace: $stackTrace');
    manifestItems.clear();
    customSnackBar(title: 'Failed to load orders');
  } finally {
    if (showLoading) {
      isLoading(false);
    }
  }
}
}