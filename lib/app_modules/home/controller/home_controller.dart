// ==================== FIXED HOME CONTROLLER ====================
import 'package:dio/dio.dart' as dio;
import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/home/model/new_order_model.dart';
import 'package:dropper/data/Repository/order_repo.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/rendering.dart';

import '../../../utils/Widgets/premissioin_helper.dart';
import '../../../utils/services/map_camera_manager.dart';
import '../model/order_model.dart';

class HomeController extends GetxController {
  final RxList<NewOrder> newOrderList = <NewOrder>[].obs;
  final RxList<Order> orderList = <Order>[].obs;
  final RxBool isLoading = false.obs;
  final Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  final RxBool showDraggableSheet = false.obs;
  final Rx<Set<Marker>> markers = Rx<Set<Marker>>({});

  var mapHeight = (Get.height * 0.8).obs;

  final String _controllerId =
      'home_controller_${DateTime.now().millisecondsSinceEpoch}';
  final MapCameraManager _cameraManager = MapCameraManager();

  LatLng? _currentLocation;
  late BitmapDescriptor currentLocationIcon;
  CameraPosition? cameraPositions;

  double markerOutputSize = 35.0;
  double markerBorderWidth = 2.0;
  double markerPadding = 2.0;
  final RxBool iconsLoaded = false.obs;

  Timer? _updateMarkersTimer;
  Timer? _cameraTimer;

  final Map<String, BitmapDescriptor> _markerIconCache = {};

  bool _isUpdatingMarkers = false;
  bool _isMapReady = false;
  bool _initialMarkersSet = false;

  final Rx<NewOrder?> selectedOrder = Rx<NewOrder?>(null);
  final RxBool showOrderDetails = false.obs;

  // ✅ FIX: Proper lifecycle management
  bool _isDisposed = false;
  bool get isControllerDisposed => _isDisposed;
  bool _isInForeground = true;
  bool isNavigatingAway = false;
  bool _isInitialized = false;
  Completer<void> _mapReadyCompleter = Completer<void>();

  @override
  void onInit() {
    super.onInit();
    _isDisposed = false;
    _isInitialized = false;
    _isMapReady = false;
    _isInForeground = true;
    isNavigatingAway = false;
    _mapReadyCompleter = Completer<void>();

    debugPrint('🟢 HomeController: Initializing...');

    isLoading.value = false;
    _preloadCurrentLocationIcon().then((_) {
      _isInitialized = true;
      debugPrint('✅ HomeController: Initialization complete');
    });
  }

// @override
// void onClose() {
//   debugPrint('🔴 HomeController: Starting disposal...');

//   // ✅ FIX: Set disposal flag FIRST
//   _isDisposed = true;
//   _isInForeground = false;
//   isNavigatingAway = true;
//   _isMapReady = false;

//   // Cancel timers
//   _updateMarkersTimer?.cancel();
//   _cameraTimer?.cancel();
//   _updateMarkersTimer = null;
//   _cameraTimer = null;

//   try {
//     _cameraManager.unregisterController(_controllerId);

//     // Only dispose map controller if it exists and we own it
//     if (mapController.value != null) {
//       try {
//         // Check if the controller is still valid before disposing
//         mapController.value!.dispose();
//         debugPrint('✅ Map controller disposed');
//       } catch (e) {
//         debugPrint('⚠️ Error disposing map controller: $e');
//       }
//       mapController.value = null;
//     }
//   } catch (e) {
//     debugPrint('⚠️ Error during cleanup: $e');
//   }

//   // Clear data collections
//   _markerIconCache.clear();
//   markers.value.clear();
//   newOrderList.clear();

//   // Complete any pending operations
//   if (!_mapReadyCompleter.isCompleted) {
//     _mapReadyCompleter.complete();
//   }

//   debugPrint('✅ HomeController: Disposal complete');
//   super.onClose();
// }

  // ✅ NEW: Safe operation wrapper
  Future<void> _safeOperation(Future<void> Function() operation,
      {String operationName = 'Operation'}) async {
    if (_isDisposed || !_isInForeground || isNavigatingAway) {
      debugPrint('⚠️ Skip $operationName - Controller not ready');
      return;
    }

    try {
      await operation();
    } catch (e) {
      if (!_isDisposed) {
        debugPrint('❌ Error in $operationName: $e');
      }
    }
  }

  // ✅ NEW: Method to handle when screen comes into view
  void onResume() {
    if (_isDisposed) {
      debugPrint('⚠️ Controller disposed, skipping onResume');
      return;
    }

    debugPrint('🟢 HomeController: Resuming');
    _isInForeground = true;
    isNavigatingAway = false;

    if (newOrderList.isNotEmpty && _isMapReady) {
      debugPrint('🔄 Refreshing markers on resume');
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!_isDisposed && _isInForeground && !isNavigatingAway) {
          _updateMarkers(moveCameraToFirst: true);
        }
      });
    }
  }

  // ✅ NEW: Method to handle when screen goes out of view
  void onPause() {
    if (_isDisposed) return;
    debugPrint('⏸️ HomeController: Pausing');
    _isInForeground = false;
  }

  // ✅ NEW: Mark that we're navigating away
  void markNavigatingAway() {
    if (_isDisposed) return;
    debugPrint('🚀 Marking: navigating away');
    isNavigatingAway = true;
  }

  Future<void> _preloadCurrentLocationIcon() async {
    try {
      final Uint8List currentLocMarker =
          await HelperFunctions().getCircularMarkerWithNestedImage(
        nestedImagePath: AppImages.navigationIcon,
        isNetworkImage: false,
        markerSize: markerOutputSize,
        backgroundColor: Colors.white,
        borderColor: AppColors.PRIMARY_COLOR,
        borderWidth: markerBorderWidth,
        padding: markerPadding,
      );

      if (!_isDisposed) {
        currentLocationIcon = BitmapDescriptor.bytes(currentLocMarker);
        iconsLoaded.value = true;
        debugPrint('✅ Current location icon preloaded');
      }
    } catch (e) {
      debugPrint('❌ Error preloading current location icon: $e');
    }
  }

  LatLng get defaultLocation => const LatLng(37.7749, -122.4194);

  double _calculateDistance(LatLng from, LatLng to) {
    const double earthRadius = 3959;

    double lat1 = from.latitude * math.pi / 180;
    double lat2 = to.latitude * math.pi / 180;
    double dLat = (to.latitude - from.latitude) * math.pi / 180;
    double dLon = (to.longitude - from.longitude) * math.pi / 180;

    double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) *
            math.cos(lat2) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);

    double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    double distance = earthRadius * c;

    return distance;
  }

  String getDistanceText(NewOrder order) {
    if (_isDisposed || _currentLocation == null) return '';

    final position = _extractPosition(order.pickupLat, order.pickupLong);
    if (position == null) return '';

    double distance = _calculateDistance(_currentLocation!, position);
    return '${distance.toStringAsFixed(1)} mi';
  }

  void closeOrderDetails({VoidCallback? onClosed}) {
    try {
      debugPrint('🚪 Closing order details...');
      if (!_isDisposed) {
        showOrderDetails.value = false;
        selectedOrder.value = null;

        if (onClosed != null) {
          scheduleMicrotask(onClosed);
        }
      }
    } catch (e) {
      debugPrint('❌ Error closing order details: $e');
    }
  }

  Future<void> getNewOrders() async {
    return _safeOperation(() async {
      debugPrint('📡 Fetching new orders...');
      isLoading(true);

      try {
        dio.Response response = await OrderRepository().getNewOrderRepo();

        if (_isDisposed || !_isInForeground || isNavigatingAway) return;

        var jsonData = jsonDecode(response.toString());
        debugPrint('✅ Response: ${jsonData['status_code']}');

        if (jsonData['status_code'] == 200) {
          NewOrderModel newOrderModel = NewOrderModel.fromJson(jsonData);
          final orders = newOrderModel.data ?? [];

          if (_isDisposed || !_isInForeground || isNavigatingAway) return;

          newOrderList.assignAll(orders);
          debugPrint("📦 Fetched ${newOrderList.length} new orders");

          if (_isMapReady &&
              mapController.value != null &&
              _isInForeground &&
              !isNavigatingAway) {
            await Future.delayed(const Duration(milliseconds: 400));
            if (!_isDisposed && _isInForeground && !isNavigatingAway) {
              await _updateMarkers(moveCameraToFirst: true);
              _initialMarkersSet = true;
            }
          }
        } else {
          debugPrint('⚠️ API Error: ${jsonData['message']}');
          if (!_isDisposed && _isInForeground && !isNavigatingAway) {
            customSnackBar(title: jsonData['message'].toString());
            await _showCurrentLocationOnly();
          }
        }
      } catch (e, sta) {
        debugPrint('❌ Error fetching orders: $e');
        debugPrint('❌ Error fetching orders: ${sta}');

        if (!_isDisposed && _isInForeground && !isNavigatingAway) {
          customSnackBar(title: "Failed to load orders");
          await _showCurrentLocationOnly();
        }
      } finally {
        if (!_isDisposed) {
          isLoading(false);
        }
      }
    }, operationName: 'get new orders');
  }

  void onMapCreated(GoogleMapController controller) async {
    // ✅ FIX: Quick disposal check
    if (_isDisposed) {
      debugPrint('⚠️ Controller disposed, skipping map creation');
      return;
    }

    try {
      // Clean up previous controller if exists
      if (mapController.value != null) {
        debugPrint('🔄 Disposing previous map controller');
        _cameraManager.unregisterController(_controllerId);
        try {
          mapController.value!.dispose();
        } catch (e) {
          debugPrint('⚠️ Error disposing previous controller: $e');
        }
      }
    } catch (e) {
      debugPrint('⚠️ Error in map cleanup: $e');
    }

    // ✅ FIX: Final disposal check
    if (_isDisposed) {
      debugPrint('⚠️ Controller disposed, skipping map assignment');
      return;
    }

    // Assign new controller
    mapController.value = controller;
    _cameraManager.registerController(_controllerId, controller);
    debugPrint('🗺️ Map controller created and registered');

    // Wait briefly for map to stabilize
    await Future.delayed(const Duration(milliseconds: 300));

    // ✅ FIX: Final validation before initialization
    if (!_isDisposed && _isInForeground && !isNavigatingAway) {
      _isMapReady = true;
      if (!_mapReadyCompleter.isCompleted) {
        _mapReadyCompleter.complete();
      }
      await _initializeMap();
    } else {
      debugPrint(
          '⚠️ Map ready but controller not available for initialization');
    }
  }

  Future<void> _initializeMap() async {
    return _safeOperation(() async {
      debugPrint('🚀 Initializing map...');

      // Step 1: Add current location marker
      await addCurrentLocationMarker();

      // Step 2: Wait for any pending operations
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 3: Load orders if online
      if (newOrderList.isEmpty) {
        debugPrint('📍 No orders found, showing current location only');
      } else {
        debugPrint('📍 Adding ${newOrderList.length} order markers');
        await _updateMarkers(moveCameraToFirst: true);
      }

      debugPrint('✅ Map initialization complete');
    }, operationName: 'map initialization');
  }

  Future<void> addCurrentLocationMarker() async {
    return _safeOperation(() async {
      try {
        // Wait for icons to load
        if (!iconsLoaded.value) {
          debugPrint('⏳ Waiting for location icon...');
          int attempts = 0;
          while (!iconsLoaded.value && attempts < 20 && !_isDisposed) {
            await Future.delayed(const Duration(milliseconds: 100));
            attempts++;
          }

          if (!iconsLoaded.value || _isDisposed) {
            debugPrint('⚠️ Icons not loaded or controller disposed');
            return;
          }
        }

        // Get current location
        final LatLng? currentLocation =
            await PermissionHelper.getCurrentLocationIfPermitted(
          onError: (msg) {
            if (_isInForeground && !isNavigatingAway && !_isDisposed) {
              customSnackBar(title: msg);
            }
          },
        );

        if (_isDisposed || !_isInForeground || isNavigatingAway) return;

        LatLng targetLocation;
        BitmapDescriptor icon;
        String markerId;

        if (currentLocation != null) {
          _currentLocation = currentLocation;
          targetLocation = currentLocation;
          icon = currentLocationIcon;
          markerId = 'current_location';
          debugPrint('📍 Using real current location: $currentLocation');
        } else {
          _currentLocation = defaultLocation;
          targetLocation = defaultLocation;
          icon =
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
          markerId = 'default_location';
          debugPrint('📍 Using default location: $defaultLocation');
        }

        // Create and add marker
        final locationMarker = Marker(
          markerId: MarkerId(markerId),
          position: targetLocation,
          infoWindow: InfoWindow(
              title: markerId == 'current_location'
                  ? 'Your Location'
                  : 'Default Location'),
          icon: icon,
          zIndex: 10,
        );

        // Update markers
        final updatedMarkers = Set<Marker>.from(markers.value);
        updatedMarkers
            .removeWhere((m) => m.markerId.value.contains('location'));
        updatedMarkers.add(locationMarker);
        markers.value = updatedMarkers;

        debugPrint('✅ Location marker added: $markerId');

        // ✅ ALWAYS move camera to location when no orders
        if (_isMapReady &&
            mapController.value != null &&
            newOrderList.isEmpty) {
          await Future.delayed(const Duration(milliseconds: 400));
          if (!_isDisposed && _isInForeground && !isNavigatingAway) {
            debugPrint('🎯 Auto-moving camera to location');
            await _safeAnimateCamera(
              CameraUpdate.newLatLngZoom(targetLocation, 14),
              operation: 'location auto-zoom',
            );
          }
        }
      } catch (e) {
        debugPrint('❌ Error in _addCurrentLocationMarker: $e');
      }
    }, operationName: 'add current location marker');
  }

  Future<void> _updateMarkers({bool moveCameraToFirst = false}) async {
    if (_isDisposed ||
        _isUpdatingMarkers ||
        !_isInForeground ||
        isNavigatingAway) {
      debugPrint('⚠️ Skip marker update');
      return;
    }

    _isUpdatingMarkers = true;

    try {
      debugPrint('🔄 Updating ${newOrderList.length} markers');

      final Set<Marker> newMarkers = {};

      Marker? currentLocationMarker;
      try {
        currentLocationMarker = markers.value.firstWhere(
          (m) =>
              m.markerId.value == 'current_location' ||
              m.markerId.value == 'default_location',
          orElse: () => throw StateError('Not found'),
        );
      } catch (e) {
        currentLocationMarker = null;
      }

      if (currentLocationMarker != null) {
        newMarkers.add(currentLocationMarker);
      }

      int validCount = 0;

      for (var order in newOrderList) {
        if (_isDisposed || !_isInForeground || isNavigatingAway) break;

        final marker = await _createMarkerForOrder(order);

        if (marker != null &&
            !_isDisposed &&
            _isInForeground &&
            !isNavigatingAway) {
          newMarkers.add(marker);
          validCount++;
        }
      }

      if (_isDisposed || !_isInForeground || isNavigatingAway) return;

      markers.value = newMarkers;

      debugPrint(
          '✅ Markers: $validCount orders + ${currentLocationMarker != null ? 1 : 0} location');

      if (!_isDisposed &&
          _isInForeground &&
          !isNavigatingAway &&
          mapController.value != null &&
          moveCameraToFirst &&
          newMarkers.length > 1) {
        await Future.delayed(const Duration(milliseconds: 500));
        if (!_isDisposed &&
            _isInForeground &&
            !isNavigatingAway &&
            mapController.value != null) {
          debugPrint('📷 Fitting markers in view');
          _fitMarkersInView();
        }
      }
    } catch (e) {
      debugPrint('❌ Error updating markers: $e');
    } finally {
      _isUpdatingMarkers = false;
    }
  }

  Future<Marker?> _createMarkerForOrder(NewOrder order) async {
    try {
      final position = _extractPosition(order.pickupLat, order.pickupLong);
      if (position == null) return null;

      String distanceText = '';
      if (_currentLocation != null) {
        double distance = _calculateDistance(_currentLocation!, position);
        distanceText = '${distance.toStringAsFixed(1)} mi';
      } else if (order.distance != null) {
        double distance = order.distance!.toDouble();
        distanceText = '${distance.toStringAsFixed(1)} mi';
      }

      final icon = await _createSimpleMarkerWithText(order, distanceText);

      return Marker(
        markerId: MarkerId('pickup_${order.id}'),
        position: position,
        icon: icon,
        consumeTapEvents: true,
        anchor: const Offset(0.5, 0.5),
        zIndex: 100,
        flat: false,
        draggable: false,
        onTap: () {
          debugPrint('🎯 Marker tapped: ${order.id}');

          if (showOrderDetails.value) {
            showOrderDetails.value = false;
            selectedOrder.value = null;
          }

          Future.delayed(const Duration(milliseconds: 50), () {
            if (!_isDisposed && _isInForeground && !isNavigatingAway) {
              selectedOrder.value = order;
              showOrderDetails.value = true;
            }
          });
        },
      );
    } catch (e) {
      debugPrint('❌ Error creating marker: $e');
      return null;
    }
  }

  Future<BitmapDescriptor> _createSimpleMarkerWithText(
      NewOrder order, String distanceText) async {
    final cacheKey = 'order_${order.id}_$distanceText';

    if (_markerIconCache.containsKey(cacheKey)) {
      return _markerIconCache[cacheKey]!;
    }

    final markerBytes = await _createSimpleMarkerBytes(
        'assets/images/marker.png', distanceText);
    final icon = BitmapDescriptor.fromBytes(markerBytes);

    _markerIconCache[cacheKey] = icon;

    return icon;
  }

  Future<Uint8List> _createSimpleMarkerBytes(
      String imagePath, String distanceText) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final size = 160.0;
    final paint = Paint()..isAntiAlias = true;

    ui.Image? image;
    try {
      final data = await rootBundle.load('assets/images/marker.png');
      image = await decodeImageFromList(data.buffer.asUint8List());

      if (image != null) {
        final srcRect = Rect.fromLTWH(
            0, 0, image.width.toDouble(), image.height.toDouble());
        final dstRect = Rect.fromLTWH(0, 0, size, size);
        canvas.drawImageRect(image, srcRect, dstRect, Paint());
      }
    } catch (e) {
      paint.color = AppColors.PRIMARY_COLOR.withOpacity(0.3);
      canvas.drawRect(Rect.fromLTWH(0, 0, size, size), paint);
    }

    if (distanceText.isNotEmpty) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: distanceText,
          style: TextStyle(
            color: AppColors.PRIMARY_COLOR,
            fontSize: 36,
            fontWeight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset((size - textPainter.width) / 2, (size - textPainter.height) / 2),
      );
    }

    final picture = recorder.endRecording();
    final img = await picture.toImage(size.toInt(), size.toInt());
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

    return byteData!.buffer.asUint8List();
  }

  LatLng? _extractPosition(dynamic lat, dynamic lng) {
    double? latitude, longitude;

    if (lat is String) {
      latitude = double.tryParse(lat);
    } else if (lat is double) {
      latitude = lat;
    }

    if (lng is String) {
      longitude = double.tryParse(lng);
    } else if (lng is double) {
      longitude = lng;
    }

    if (_isValidLatLng(latitude, longitude)) {
      return LatLng(latitude!, longitude!);
    }
    return null;
  }

  bool _isValidLatLng(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    if (lat < -90 || lat > 90) return false;
    if (lng < -180 || lng > 180) return false;
    if (lat == 0.0 && lng == 0.0) return false;
    return true;
  }

  Future<void> _safeAnimateCamera(CameraUpdate cameraUpdate,
      {String? operation}) async {
    if (_isDisposed ||
        !_isInForeground ||
        isNavigatingAway ||
        mapController.value == null) {
      debugPrint(
          '⚠️ Skip camera animation: disposed=$_isDisposed, foreground=$_isInForeground, navigating=$isNavigatingAway');
      return;
    }

    try {
      await mapController.value!.animateCamera(cameraUpdate);
      debugPrint('✅ Camera: $operation');
    } catch (e) {
      debugPrint('❌ Camera animation error: $e');
    }
  }

  void _fitMarkersInView() {
    if (markers.value.isEmpty ||
        mapController.value == null ||
        _isDisposed ||
        !_isInForeground ||
        isNavigatingAway) {
      return;
    }

    try {
      final bounds = _calculateBounds();

      Future.delayed(const Duration(milliseconds: 300), () async {
        if (!_isDisposed &&
            _isInForeground &&
            !isNavigatingAway &&
            mapController.value != null) {
          await _safeAnimateCamera(
            CameraUpdate.newLatLngBounds(bounds, 100),
            operation: 'fit all markers',
          );
        }
      });
    } catch (e) {
      debugPrint('❌ Error fitting markers: $e');
    }
  }

  LatLngBounds _calculateBounds() {
    final positions = markers.value.map((m) => m.position).toList();

    if (positions.length == 1) {
      final p = positions.first;
      return LatLngBounds(
        southwest: LatLng(p.latitude - 0.01, p.longitude - 0.01),
        northeast: LatLng(p.latitude + 0.01, p.longitude + 0.01),
      );
    }

    double minLat = positions.first.latitude;
    double maxLat = positions.first.latitude;
    double minLng = positions.first.longitude;
    double maxLng = positions.first.longitude;

    for (var pos in positions) {
      minLat = math.min(minLat, pos.latitude);
      maxLat = math.max(maxLat, pos.latitude);
      minLng = math.min(minLng, pos.longitude);
      maxLng = math.max(maxLng, pos.longitude);
    }

    double latPadding = (maxLat - minLat) * 0.2;
    double lngPadding = (maxLng - minLng) * 0.2;

    if (latPadding < 0.01) latPadding = 0.01;
    if (lngPadding < 0.01) lngPadding = 0.01;

    return LatLngBounds(
      southwest: LatLng(minLat - latPadding, minLng - lngPadding),
      northeast: LatLng(maxLat + latPadding, maxLng + lngPadding),
    );
  }

  Future<void> _showCurrentLocationOnly() async {
    if (_isDisposed || !_isInForeground || isNavigatingAway) return;

    markers.value = {};
    await addCurrentLocationMarker();
  }

  Future<void> refreshData() async {
    return _safeOperation(() async {
      debugPrint('🔄 ===== REFRESH START =====');
      isLoading(true);

      try {
        // Step 1: Clear existing data
        newOrderList.clear();
        markers.value = {};
        closeOrderDetails();
        _markerIconCache.clear();

        // Step 2: Wait for map to be ready if needed
        if (!_isMapReady && !_mapReadyCompleter.isCompleted) {
          debugPrint('⏳ Waiting for map to be ready...');
          await _mapReadyCompleter.future.timeout(const Duration(seconds: 5));
        }

        // Step 3: Always show current location first
        await addCurrentLocationMarker();
        await Future.delayed(const Duration(milliseconds: 300));

        // Step 4: Fetch new orders
        await getNewOrders();

        debugPrint('✅ ===== REFRESH COMPLETE =====');
      } catch (e) {
        debugPrint('❌ Refresh error: $e');
        if (!_isDisposed && _isInForeground && !isNavigatingAway) {
          customSnackBar(title: 'Failed to refresh data');
        }
      } finally {
        if (!_isDisposed) {
          isLoading(false);
        }
      }
    }, operationName: 'refresh data');
  }

  // ✅ NEW: Complete reset for after order acceptance
  void resetAllData() {
    if (_isDisposed) return;

    debugPrint('🧹 Resetting all HomeController data');

    // Clear data but keep controller active
    newOrderList.clear();
    markers.value = {};
    _currentLocation = null;
    selectedOrder.value = null;
    showOrderDetails.value = false;
    showDraggableSheet.value = false;
    isLoading.value = false;
    mapHeight.value = Get.height * 0.8;
    _initialMarkersSet = false;
    _markerIconCache.clear();
    isNavigatingAway = false;

    debugPrint('✅ HomeController: Data reset complete');
  }

  void clearData() {
    if (_isDisposed) return;

    debugPrint('🗑️ Clearing data');
    newOrderList.clear();
    markers.value = {};
    _currentLocation = null;
    closeOrderDetails();
    _markerIconCache.clear();
    isNavigatingAway = false;
  }
}
// // ==================== UPDATED HOME CONTROLLER ====================
// import 'package:dio/dio.dart' as dio;
// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/home/model/new_order_model.dart';
// import 'package:dropper/data/Repository/order_repo.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'dart:async';
// import 'dart:math' as math;
// import 'dart:ui' as ui;
// import 'dart:typed_data';
// import 'package:flutter/rendering.dart';

// import '../../../utils/Widgets/premissioin_helper.dart';
// import '../../../utils/services/map_camera_manager.dart';
// import '../model/order_model.dart';

// class HomeController extends GetxController {
//   final RxList<NewOrder> newOrderList = <NewOrder>[].obs;
//   final RxList<Order> orderList = <Order>[].obs;
//   final RxBool isLoading = false.obs;
//   final Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
//   final RxBool showDraggableSheet = false.obs;
//   final Rx<Set<Marker>> markers = Rx<Set<Marker>>({});

//   var mapHeight = (Get.height * 0.8).obs;

//   final String _controllerId =
//       'home_controller_${DateTime.now().millisecondsSinceEpoch}';
//   final MapCameraManager _cameraManager = MapCameraManager();

//   LatLng? _currentLocation;
//   late BitmapDescriptor currentLocationIcon;
//   CameraPosition? cameraPositions;

//   double markerOutputSize = 35.0;
//   double markerBorderWidth = 2.0;
//   double markerPadding = 2.0;
//   final RxBool iconsLoaded = false.obs;
//   bool isDisposed = false;

//   Timer? _updateMarkersTimer;
//   Timer? _cameraTimer;
//   Completer<void>? _currentOperation;

//   final Map<String, BitmapDescriptor> _markerIconCache = {};

//   bool _isUpdatingMarkers = false;
//   bool _isInitializing = false;
//   bool _mapReady = false;
//   bool _initialMarkersSet = false;

//   final Rx<NewOrder?> selectedOrder = Rx<NewOrder?>(null);
//   final RxBool showOrderDetails = false.obs;

//   // ✅ FIX: Add flags to track lifecycle and navigation state
//   bool _isInForeground = true;
//   bool isNavigatingAway = false;

//   @override
//   void onInit() {
//     super.onInit();
//     isDisposed = false;
//     _isInitializing = true;
//     _isInForeground = true;
//     isNavigatingAway = false;

//     debugPrint('🟢 HomeController: Initializing...');

//     isLoading.value = false;
//     _preloadCurrentLocationIcon();

//     _isInitializing = false;
//     debugPrint('✅ HomeController: Initialization complete');
//   }

// @override
// void onClose() {
//   debugPrint('🔴 HomeController: Starting disposal...');
  
//   // ✅ FIX: Set disposal flag FIRST
//   isDisposed = true;
//   _isInForeground = false;
//   isNavigatingAway = true;
//   _mapReady = false;

//   _updateMarkersTimer?.cancel();
//   _cameraTimer?.cancel();

//   try {
//     _cameraManager.unregisterController(_controllerId);

//     if (mapController.value != null) {
//       try {
//         mapController.value!.dispose();
//         debugPrint('✅ Map controller disposed');
//       } catch (e) {
//         debugPrint('⚠️ Error disposing map controller: $e');
//       }
//       mapController.value = null;
//     }
//   } catch (e) {
//     debugPrint('⚠️ Error during cleanup: $e');
//   }

//   _markerIconCache.clear();
//   markers.value = {};
//   newOrderList.clear();

//   debugPrint('✅ HomeController: Disposal complete');
//   super.onClose();
// }


//   // ✅ NEW: Method to handle when screen comes into view
//   void onResume() {
//      if (isDisposed) {
//     debugPrint('⚠️ Controller disposed, skipping onResume');
//     return;
//   }
//     debugPrint('🟢 HomeController: Resuming');
//     _isInForeground = true;
//     isNavigatingAway = false;

//     if (newOrderList.isNotEmpty && _mapReady) {
//       debugPrint('🔄 Refreshing markers on resume');
//       Future.delayed(const Duration(milliseconds: 500), () {
//         if (!isDisposed && _isInForeground && !isNavigatingAway) {
//           _updateMarkers(moveCameraToFirst: true);
//         }
//       });
//     }
//   }

//   // ✅ NEW: Method to handle when screen goes out of view
//   void onPause() {
//      if (isDisposed) return;
//     debugPrint('⏸️ HomeController: Pausing');
//     _isInForeground = false;
//   }

//   // ✅ NEW: Mark that we're navigating away
//   void markNavigatingAway() {
//       if (isDisposed) return;

//     debugPrint('🚀 Marking: navigating away');
//     isNavigatingAway = true;
//   }

//   Future<void> _preloadCurrentLocationIcon() async {
//     try {
//       final Uint8List currentLocMarker =
//           await HelperFunctions().getCircularMarkerWithNestedImage(
//         nestedImagePath: AppImages.navigationIcon,
//         isNetworkImage: false,
//         markerSize: markerOutputSize,
//         backgroundColor: Colors.white,
//         borderColor: AppColors.PRIMARY_COLOR,
//         borderWidth: markerBorderWidth,
//         padding: markerPadding,
//       );

//       if (!isDisposed) {
//         currentLocationIcon = BitmapDescriptor.bytes(currentLocMarker);
//         iconsLoaded.value = true;
//         debugPrint('✅ Current location icon preloaded');
//       }
//     } catch (e) {
//       debugPrint('❌ Error preloading current location icon: $e');
//     }
//   }

//   LatLng get defaultLocation => const LatLng(37.7749, -122.4194);

//   double _calculateDistance(LatLng from, LatLng to) {
//     const double earthRadius = 3959;

//     double lat1 = from.latitude * math.pi / 180;
//     double lat2 = to.latitude * math.pi / 180;
//     double dLat = (to.latitude - from.latitude) * math.pi / 180;
//     double dLon = (to.longitude - from.longitude) * math.pi / 180;

//     double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
//         math.cos(lat1) *
//             math.cos(lat2) *
//             math.sin(dLon / 2) *
//             math.sin(dLon / 2);

//     double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
//     double distance = earthRadius * c;

//     return distance;
//   }

//   String getDistanceText(NewOrder order) {
//   if (isDisposed || _currentLocation == null) return '';

//     final position = _extractPosition(order.pickupLat, order.pickupLong);
//     if (position == null) return '';

//     double distance = _calculateDistance(_currentLocation!, position);
//     return '${distance.toStringAsFixed(1)} mi';
//   }

//   void closeOrderDetails({VoidCallback? onClosed}) {
//     try {
//       debugPrint('🚪 Closing order details...');
//       if (!isDisposed) {
//         showOrderDetails.value = false;
//         selectedOrder.value = null;

//         if (onClosed != null) {
//           scheduleMicrotask(onClosed);
//         }
//       }
//     } catch (e) {
//       debugPrint('❌ Error closing order details: $e');
//     }
//   }

//   Future<void> getNewOrders() async {
//     // ✅ FIX: Check all safety conditions
//     if (isDisposed || !_isInForeground || isNavigatingAway) {
//       debugPrint(
//           '⚠️ Controller disposed/paused/navigating, skipping getNewOrders');
//       return;
//     }

//     try {
//       debugPrint('📡 Fetching new orders...');
//       isLoading(true);

//       dio.Response response = await OrderRepository().getNewOrderRepo();

//       if (isDisposed || !_isInForeground || isNavigatingAway) return;

//       var jsonData = jsonDecode(response.toString());
//       debugPrint('✅ Response: ${jsonData['status_code']}');

//       if (jsonData['status_code'] == 200) {
//         NewOrderModel newOrderModel = NewOrderModel.fromJson(jsonData);
//         final orders = newOrderModel.data ?? [];

//         if (isDisposed || !_isInForeground || isNavigatingAway) return;

//         newOrderList.assignAll(orders);
//         debugPrint("📦 Fetched ${newOrderList.length} new orders");

//         if (_mapReady &&
//             mapController.value != null &&
//             _isInForeground &&
//             !isNavigatingAway) {
//           await Future.delayed(const Duration(milliseconds: 400));
//           if (!isDisposed && _isInForeground && !isNavigatingAway) {
//             await _updateMarkers(moveCameraToFirst: true);
//             _initialMarkersSet = true;
//           }
//         }
//       } else {
//         debugPrint('⚠️ API Error: ${jsonData['message']}');
//         if (!isDisposed && _isInForeground && !isNavigatingAway) {
//           customSnackBar(title: jsonData['message'].toString());
//           await _showCurrentLocationOnly();
//         }
//       }
//     } catch (e) {
//       debugPrint('❌ Error fetching orders: $e');
//       if (!isDisposed && _isInForeground && !isNavigatingAway) {
//         customSnackBar(title: "Failed to load orders");
//         await _showCurrentLocationOnly();
//       }
//     } finally {
//       if (!isDisposed) {
//         isLoading(false);
//       }
//     }
//   }

// void onMapCreated(GoogleMapController controller) async {
//   // ✅ FIX: Enhanced disposal check at start
//   if (isDisposed) {
//     debugPrint('⚠️ Controller disposed, cannot create map - disposing controller');
//     try {
//       controller.dispose();
//     } catch (e) {
//       debugPrint('⚠️ Error disposing map controller: $e');
//     }
//     return;
//   }

//   try {
//     if (mapController.value != null) {
//       debugPrint('🔄 Disposing previous map controller');
//       _cameraManager.unregisterController(_controllerId);
//       try {
//         mapController.value!.dispose();
//       } catch (e) {
//         debugPrint('⚠️ Error disposing: $e');
//       }
//     }
//   } catch (e) {
//     debugPrint('⚠️ Error in cleanup: $e');
//   }

//   // ✅ FIX: Final disposal check before assignment
//   if (isDisposed) {
//     debugPrint('⚠️ Controller disposed during cleanup - disposing new controller');
//     try {
//       controller.dispose();
//     } catch (e) {
//       debugPrint('⚠️ Error disposing new controller: $e');
//     }
//     return;
//   }

//   mapController.value = controller;
//   _cameraManager.registerController(_controllerId, controller);
//   debugPrint('🗺️ Map controller created');

//   await Future.delayed(const Duration(milliseconds: 600));

//   // ✅ FIX: Final check before initialization
//   if (!isDisposed && _isInForeground && !isNavigatingAway) {
//     _mapReady = true;
//     await _initializeMap();
//   }
// }

//   Future<void> _initializeMap() async {
//     if (isDisposed || !_isInForeground || isNavigatingAway) return;

//     try {
//       debugPrint('🚀 Initializing map...');

//       await _addCurrentLocationMarker();
//       await Future.delayed(const Duration(milliseconds: 400));

//       if (newOrderList.isNotEmpty &&
//           !isDisposed &&
//           _isInForeground &&
//           !isNavigatingAway) {
//         debugPrint('📍 Adding order markers...');
//         await _updateMarkers(moveCameraToFirst: true);
//         _initialMarkersSet = true;
//       }
//     } catch (e) {
//       debugPrint('❌ Error initializing map: $e');
//     }
//   }

//   Future<void> _addCurrentLocationMarker() async {
//     if (isDisposed || !_isInForeground || isNavigatingAway) return;

//     try {
//       int attempts = 0;
//       while (!iconsLoaded.value && attempts < 15 && !isDisposed) {
//         await Future.delayed(const Duration(milliseconds: 100));
//         attempts++;
//       }

//       if (!iconsLoaded.value || isDisposed || isNavigatingAway) return;

//       final LatLng? currentLocation =
//           await PermissionHelper.getCurrentLocationIfPermitted(
//         onError: (msg) {
//           if (_isInForeground && !isNavigatingAway) {
//             customSnackBar(title: msg);
//           }
//         },
//       );

//       if (isDisposed || !_isInForeground || isNavigatingAway) return;

//       if (currentLocation != null) {
//         _currentLocation = currentLocation;

//         final currentMarker = Marker(
//           markerId: const MarkerId('current_location'),
//           position: currentLocation,
//           infoWindow: const InfoWindow(title: 'Your Location'),
//           icon: currentLocationIcon,
//           zIndex: 10,
//         );

//         final updatedMarkers = Set<Marker>.from(markers.value);
//         updatedMarkers.removeWhere((m) =>
//             m.markerId.value == 'current_location' ||
//             m.markerId.value == 'default_location');
//         updatedMarkers.add(currentMarker);
//         markers.value = updatedMarkers;

//         debugPrint('✅ Current location marker added');

//         if (!isDisposed &&
//             _isInForeground &&
//             !isNavigatingAway &&
//             mapController.value != null &&
//             newOrderList.isEmpty) {
//           await Future.delayed(const Duration(milliseconds: 500));
//           if (!isDisposed && _isInForeground && !isNavigatingAway) {
//             await _safeAnimateCamera(
//               CameraUpdate.newLatLngZoom(currentLocation, 14),
//               operation: 'current location',
//             );
//           }
//         }
//       } else {
//         _currentLocation = defaultLocation;

//         final defaultMarker = Marker(
//           markerId: const MarkerId('default_location'),
//           position: defaultLocation,
//           infoWindow: const InfoWindow(title: 'Default Location'),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
//         );

//         final updatedMarkers = Set<Marker>.from(markers.value);
//         updatedMarkers.add(defaultMarker);
//         markers.value = updatedMarkers;

//         if (!isDisposed &&
//             _isInForeground &&
//             !isNavigatingAway &&
//             mapController.value != null &&
//             newOrderList.isEmpty) {
//           await _safeAnimateCamera(
//             CameraUpdate.newLatLngZoom(defaultLocation, 12),
//             operation: 'default location',
//           );
//         }
//       }
//     } catch (e) {
//       debugPrint('❌ Error adding location marker: $e');
//     }
//   }

//   Future<void> _updateMarkers({bool moveCameraToFirst = false}) async {
//     if (isDisposed ||
//         _isUpdatingMarkers ||
//         !_isInForeground ||
//         isNavigatingAway) {
//       debugPrint('⚠️ Skip marker update');
//       return;
//     }

//     _isUpdatingMarkers = true;

//     try {
//       debugPrint('🔄 Updating ${newOrderList.length} markers');

//       final Set<Marker> newMarkers = {};

//       Marker? currentLocationMarker;
//       try {
//         currentLocationMarker = markers.value.firstWhere(
//           (m) =>
//               m.markerId.value == 'current_location' ||
//               m.markerId.value == 'default_location',
//           orElse: () => throw StateError('Not found'),
//         );
//       } catch (e) {
//         currentLocationMarker = null;
//       }

//       if (currentLocationMarker != null) {
//         newMarkers.add(currentLocationMarker);
//       }

//       int validCount = 0;

//       for (var order in newOrderList) {
//         if (isDisposed || !_isInForeground || isNavigatingAway) break;

//         final marker = await _createMarkerForOrder(order);

//         if (marker != null &&
//             !isDisposed &&
//             _isInForeground &&
//             !isNavigatingAway) {
//           newMarkers.add(marker);
//           validCount++;
//         }
//       }

//       if (isDisposed || !_isInForeground || isNavigatingAway) return;

//       markers.value = newMarkers;

//       debugPrint(
//           '✅ Markers: $validCount orders + ${currentLocationMarker != null ? 1 : 0} location');

//       if (!isDisposed &&
//           _isInForeground &&
//           !isNavigatingAway &&
//           mapController.value != null &&
//           moveCameraToFirst &&
//           newMarkers.length > 1) {
//         await Future.delayed(const Duration(milliseconds: 500));
//         if (!isDisposed &&
//             _isInForeground &&
//             !isNavigatingAway &&
//             mapController.value != null) {
//           debugPrint('📷 Fitting markers in view');
//           _fitMarkersInView();
//         }
//       }
//     } catch (e) {
//       debugPrint('❌ Error updating markers: $e');
//     } finally {
//       _isUpdatingMarkers = false;
//     }
//   }

//   Future<Marker?> _createMarkerForOrder(NewOrder order) async {
//     try {
//       final position = _extractPosition(order.pickupLat, order.pickupLong);
//       if (position == null) return null;

//       String distanceText = '';
//       if (_currentLocation != null) {
//         double distance = _calculateDistance(_currentLocation!, position);
//         distanceText = '${distance.toStringAsFixed(1)} mi';
//       } else if (order.distance != null) {
//         double distance = order.distance!.toDouble();
//         distanceText = '${distance.toStringAsFixed(1)} mi';
//       }

//       final icon = await _createSimpleMarkerWithText(order, distanceText);

//       return Marker(
//         markerId: MarkerId('pickup_${order.id}'),
//         position: position,
//         icon: icon,
//         consumeTapEvents: true,
//         anchor: const Offset(0.5, 0.5),
//         zIndex: 100,
//         flat: false,
//         draggable: false,
//         onTap: () {
//           debugPrint('🎯 Marker tapped: ${order.id}');

//           if (showOrderDetails.value) {
//             showOrderDetails.value = false;
//             selectedOrder.value = null;
//           }

//           Future.delayed(const Duration(milliseconds: 50), () {
//             if (!isDisposed && _isInForeground && !isNavigatingAway) {
//               selectedOrder.value = order;
//               showOrderDetails.value = true;
//             }
//           });
//         },
//       );
//     } catch (e) {
//       debugPrint('❌ Error creating marker: $e');
//       return null;
//     }
//   }

//   Future<BitmapDescriptor> _createSimpleMarkerWithText(
//       NewOrder order, String distanceText) async {
//     final cacheKey = 'order_${order.id}_$distanceText';

//     if (_markerIconCache.containsKey(cacheKey)) {
//       return _markerIconCache[cacheKey]!;
//     }

//     final markerBytes = await _createSimpleMarkerBytes(
//         'assets/images/marker.png', distanceText);
//     final icon = BitmapDescriptor.fromBytes(markerBytes);

//     _markerIconCache[cacheKey] = icon;

//     return icon;
//   }

//   Future<Uint8List> _createSimpleMarkerBytes(
//       String imagePath, String distanceText) async {
//     final recorder = ui.PictureRecorder();
//     final canvas = Canvas(recorder);
//     final size = 160.0;
//     final paint = Paint()..isAntiAlias = true;

//     ui.Image? image;
//     try {
//       final data = await rootBundle.load('assets/images/marker.png');
//       image = await decodeImageFromList(data.buffer.asUint8List());

//       if (image != null) {
//         final srcRect = Rect.fromLTWH(
//             0, 0, image.width.toDouble(), image.height.toDouble());
//         final dstRect = Rect.fromLTWH(0, 0, size, size);
//         canvas.drawImageRect(image, srcRect, dstRect, Paint());
//       }
//     } catch (e) {
//       paint.color = AppColors.PRIMARY_COLOR.withOpacity(0.3);
//       canvas.drawRect(Rect.fromLTWH(0, 0, size, size), paint);
//     }

//     if (distanceText.isNotEmpty) {
//       final textPainter = TextPainter(
//         text: TextSpan(
//           text: distanceText,
//           style: TextStyle(
//             color: AppColors.PRIMARY_COLOR,
//             fontSize: 36,
//             fontWeight: FontWeight.w900,
//           ),
//         ),
//         textDirection: TextDirection.ltr,
//       );

//       textPainter.layout();
//       textPainter.paint(
//         canvas,
//         Offset((size - textPainter.width) / 2, (size - textPainter.height) / 2),
//       );
//     }

//     final picture = recorder.endRecording();
//     final img = await picture.toImage(size.toInt(), size.toInt());
//     final byteData = await img.toByteData(format: ui.ImageByteFormat.png);

//     return byteData!.buffer.asUint8List();
//   }

//   LatLng? _extractPosition(dynamic lat, dynamic lng) {
//     double? latitude, longitude;

//     if (lat is String) {
//       latitude = double.tryParse(lat);
//     } else if (lat is double) {
//       latitude = lat;
//     }

//     if (lng is String) {
//       longitude = double.tryParse(lng);
//     } else if (lng is double) {
//       longitude = lng;
//     }

//     if (_isValidLatLng(latitude, longitude)) {
//       return LatLng(latitude!, longitude!);
//     }
//     return null;
//   }

//   bool _isValidLatLng(double? lat, double? lng) {
//     if (lat == null || lng == null) return false;
//     if (lat < -90 || lat > 90) return false;
//     if (lng < -180 || lng > 180) return false;
//     if (lat == 0.0 && lng == 0.0) return false;
//     return true;
//   }

//   Future<void> _safeAnimateCamera(CameraUpdate cameraUpdate,
//       {String? operation}) async {
//     if (isDisposed ||
//         !_isInForeground ||
//         isNavigatingAway ||
//         mapController.value == null) {
//       debugPrint(
//           '⚠️ Skip camera animation: disposed=$isDisposed, foreground=$_isInForeground, navigating=$isNavigatingAway');
//       return;
//     }

//     try {
//       await mapController.value!.animateCamera(cameraUpdate);
//       debugPrint('✅ Camera: $operation');
//     } catch (e) {
//       debugPrint('❌ Camera animation error: $e');
//     }
//   }

//   void _fitMarkersInView() {
//     if (markers.value.isEmpty ||
//         mapController.value == null ||
//         isDisposed ||
//         !_isInForeground ||
//         isNavigatingAway) {
//       return;
//     }

//     try {
//       final bounds = _calculateBounds();

//       Future.delayed(const Duration(milliseconds: 300), () async {
//         if (!isDisposed &&
//             _isInForeground &&
//             !isNavigatingAway &&
//             mapController.value != null) {
//           await _safeAnimateCamera(
//             CameraUpdate.newLatLngBounds(bounds, 100),
//             operation: 'fit all markers',
//           );
//         }
//       });
//     } catch (e) {
//       debugPrint('❌ Error fitting markers: $e');
//     }
//   }

//   LatLngBounds _calculateBounds() {
//     final positions = markers.value.map((m) => m.position).toList();

//     if (positions.length == 1) {
//       final p = positions.first;
//       return LatLngBounds(
//         southwest: LatLng(p.latitude - 0.01, p.longitude - 0.01),
//         northeast: LatLng(p.latitude + 0.01, p.longitude + 0.01),
//       );
//     }

//     double minLat = positions.first.latitude;
//     double maxLat = positions.first.latitude;
//     double minLng = positions.first.longitude;
//     double maxLng = positions.first.longitude;

//     for (var pos in positions) {
//       minLat = math.min(minLat, pos.latitude);
//       maxLat = math.max(maxLat, pos.latitude);
//       minLng = math.min(minLng, pos.longitude);
//       maxLng = math.max(maxLng, pos.longitude);
//     }

//     double latPadding = (maxLat - minLat) * 0.2;
//     double lngPadding = (maxLng - minLng) * 0.2;

//     if (latPadding < 0.01) latPadding = 0.01;
//     if (lngPadding < 0.01) lngPadding = 0.01;

//     return LatLngBounds(
//       southwest: LatLng(minLat - latPadding, minLng - lngPadding),
//       northeast: LatLng(maxLat + latPadding, maxLng + lngPadding),
//     );
//   }

//   Future<void> _showCurrentLocationOnly() async {
//     if (isDisposed || !_isInForeground || isNavigatingAway) return;

//     markers.value = {};
//     await _addCurrentLocationMarker();
//   }

// Future<void> refreshData() async {
//   // ✅ FIX: Add comprehensive disposal check at start
//   if (isDisposed || !_isInForeground || isNavigatingAway) {
//     debugPrint('⚠️ Skip refresh - Controller not ready');
//     return;
//   }

//   try {
//     debugPrint('🔄 ===== REFRESH START =====');
//     isLoading(true);

//     newOrderList.clear();
//     markers.value = {};
//     closeOrderDetails();
//     _initialMarkersSet = false;
//     _markerIconCache.clear();

//     // ✅ FIX: Check disposal before each step
//     if (!isDisposed && _isInForeground && !isNavigatingAway) {
//       await _addCurrentLocationMarker();
//     }

//     if (!isDisposed && _isInForeground && !isNavigatingAway) {
//       await Future.delayed(const Duration(milliseconds: 500));
//     }

//     // ✅ FIX: Final disposal check before API call
//     if (!isDisposed && _isInForeground && !isNavigatingAway) {
//       await getNewOrders();
//     }

//     debugPrint('✅ ===== REFRESH COMPLETE =====');
//   } catch (e) {
//     debugPrint('❌ Refresh error: $e');
//     if (!isDisposed && _isInForeground && !isNavigatingAway) {
//       customSnackBar(title: 'Failed to refresh');
//     }
//   } finally {
//     if (!isDisposed) {
//       isLoading(false);
//     }
//   }
// }


//   // ✅ NEW: Complete reset for after order acceptance
// void resetAllData() {
//   if (isDisposed) return;

//   debugPrint('🧹 Resetting all HomeController data');
  
//   // ✅ SET DISPOSED FLAG TO PREVENT ANY FURTHER OPERATIONS
//   isDisposed = true;
//   isNavigatingAway = true;
//   _isInForeground = false;
  
//   newOrderList.clear();
//   markers.value = {};
//   _currentLocation = null;
//   selectedOrder.value = null;
//   showOrderDetails.value = false;
//   showDraggableSheet.value = false;
//   isLoading.value = false;
//   mapHeight.value = Get.height * 0.8;
//   _initialMarkersSet = false;
//   _mapReady = false;
//   _markerIconCache.clear();

//   debugPrint('✅ HomeController: COMPLETELY reset and disposed');
// }

//   void clearData() {
//     if (isDisposed) return;

//     debugPrint('🗑️ Clearing data');
//     newOrderList.clear();
//     markers.value = {};
//     _currentLocation = null;
//     closeOrderDetails();
//     _initialMarkersSet = false;
//     _markerIconCache.clear();
//   }
// }
