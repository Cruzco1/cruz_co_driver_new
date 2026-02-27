import 'dart:io';
import 'dart:math';
import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/home/model/new_order_model.dart';
import 'package:dropper/app_modules/order_details/model/order_model.dart';
import 'package:dropper/data/Repository/order_repo.dart';
import 'package:dropper/utils/Widgets/premissioin_helper.dart';
import 'package:dropper/utils/services/directions_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../home/controller/home_controller.dart';
import '../../home/model/new_order_model.dart' as home;
import '../../manifest/controller/manifest_controller.dart';
import '../../manifest/model/manifest_model.dart';

class OrderDetailsController extends GetxController {
  final Rxn<NewOrder> order = Rxn<NewOrder>();
  final RxBool isLoading = true.obs;

  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  var mapHeight = (Get.height * 0.65).obs;

  BitmapDescriptor? pickupIcon;
  BitmapDescriptor? dropoffIcon;
  BitmapDescriptor? currentLocationIcon;

  LatLng? currentLocation;

  double markerOutputSize = 35.0;
  double markerBorderWidth = 2.0;
  double markerPadding = 2.0;

  static const int MAX_POLYLINE_POINTS = 300;
  static const double MAX_DISTANCE_KM = 50.0;
  static const double SIMPLIFICATION_TOLERANCE = 0.002;

  // Geofencing constants - adjust these as needed
  // static const double PICKUP_RADIUS_METERS = 100.0; // 100 meters for pickup
  // static const double DELIVERY_RADIUS_METERS = 100.0; // 100 meters for delivery

  final Map<String, BitmapDescriptor> _markerCache = {};
  final RxList<String> pickupImagePaths = <String>[].obs;
  bool _isProcessingActiveOrder = false;

  @override
  void onInit() {
    super.onInit();
    _preCacheMarkers();
  }

  Future<void> _preCacheMarkers() async {
    try {
      currentLocationIcon = await getCustomMarker(
        imagePath: AppImages.navigationIcon,
        useCache: false,
      );
      dropoffIcon = await getCustomMarker(
        imagePath: AppImages.homePng,
        useCache: false,
      );
    } catch (e) {
      debugPrint('Error pre-caching markers: $e');
    }
  }

  void onMapCreated(GoogleMapController controller) {
    mapController.value = controller;
    Future.delayed(const Duration(milliseconds: 300), () {
      _fitBoundsToMarkers();
    });
  }

  /// Calculate distance between two LatLng points in meters
  double calculateDistanceInMeters(LatLng point1, LatLng point2) {
    const double earthRadius = 6371000; // Earth radius in meters

    double lat1Rad = point1.latitude * pi / 180;
    double lat2Rad = point2.latitude * pi / 180;
    double deltaLatRad = (point2.latitude - point1.latitude) * pi / 180;
    double deltaLngRad = (point2.longitude - point1.longitude) * pi / 180;

    double a = sin(deltaLatRad / 2) * sin(deltaLatRad / 2) +
        cos(lat1Rad) *
            cos(lat2Rad) *
            sin(deltaLngRad / 2) *
            sin(deltaLngRad / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c; // Returns distance in meters
  }

  /// Check if driver is within pickup location radius
  /// Check if driver is within pickup location radius
  // Constants - Add these at the top of your controller class
  static const double PICKUP_RADIUS_METERS = 500.34; // 1 mile in meters
  static const double DELIVERY_RADIUS_METERS = 500.34; // 1 mile in meters

  /// Check if driver is within pickup location radius
  Future<bool> isDriverAtPickupLocation() async {
    try {
      // Get current location
      final LatLng? currentLoc =
          await PermissionHelper.getCurrentLocationIfPermitted(
        onError: (msg) {
          customSnackBar(title: msg);
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          debugPrint('⏱️ Location timeout');
          return null;
        },
      );

      if (currentLoc == null) {
        customSnackBar(title: 'Unable to get your current location');
        return false;
      }

      // Get pickup location
      if (order.value?.pickupLat == null || order.value?.pickupLong == null) {
        customSnackBar(title: 'Pickup location not available');
        return false;
      }

      final double? pickupLat = double.tryParse(order.value!.pickupLat!);
      final double? pickupLong = double.tryParse(order.value!.pickupLong!);

      if (pickupLat == null || pickupLong == null) {
        customSnackBar(title: 'Invalid pickup location');
        return false;
      }

      final LatLng pickupLocation = LatLng(pickupLat, pickupLong);

      // Calculate distance
      final double distanceInMeters =
          calculateDistanceInMeters(currentLoc, pickupLocation);

      debugPrint(
          '📍 Distance from pickup: ${distanceInMeters.toStringAsFixed(2)} meters');
      debugPrint('📍 Required radius: $PICKUP_RADIUS_METERS meters (1 mile)');

      // Check if within 1 mile radius
      if (distanceInMeters > PICKUP_RADIUS_METERS) {
        final distanceInMiles = (distanceInMeters / 500.34).toStringAsFixed(2);
        customSnackBar(
            title:
                'You are $distanceInMiles miles away. Please move within 1 mile of the pickup location');
        return false;
      }

      debugPrint('✅ Driver is within 1 mile of pickup location');
      return true;
    } catch (e) {
      debugPrint('❌ Error checking pickup location: $e');
      customSnackBar(title: 'Error verifying your location');
      return false;
    }
  }

  /// Check if driver is within delivery location radius
  Future<bool> isDriverAtDeliveryLocation() async {
    try {
      // Get current location
      final LatLng? currentLoc =
          await PermissionHelper.getCurrentLocationIfPermitted(
        onError: (msg) {
          customSnackBar(title: msg);
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          debugPrint('⏱️ Location timeout');
          return null;
        },
      );

      if (currentLoc == null) {
        customSnackBar(title: 'Unable to get your current location');
        return false;
      }

      // Get delivery location
      if (order.value?.deliveryLat == null ||
          order.value?.deliveryLong == null) {
        customSnackBar(title: 'Delivery location not available');
        return false;
      }

      final double? deliveryLat = double.tryParse(order.value!.deliveryLat!);
      final double? deliveryLong = double.tryParse(order.value!.deliveryLong!);

      if (deliveryLat == null || deliveryLong == null) {
        customSnackBar(title: 'Invalid delivery location');
        return false;
      }

      final LatLng deliveryLocation = LatLng(deliveryLat, deliveryLong);

      // Calculate distance
      final double distanceInMeters =
          calculateDistanceInMeters(currentLoc, deliveryLocation);

      debugPrint(
          '📍 Distance from delivery: ${distanceInMeters.toStringAsFixed(2)} meters');
      debugPrint('📍 Required radius: $DELIVERY_RADIUS_METERS meters (1 mile)');

      // Check if within 1 mile radius
      if (distanceInMeters > DELIVERY_RADIUS_METERS) {
        final distanceInMiles = (distanceInMeters / 500.34).toStringAsFixed(2);
        customSnackBar(
            title:
                'You are $distanceInMiles miles away. Please move within 1 mile of the delivery address');
        return false;
      }

      debugPrint('✅ Driver is within 1 mile of delivery location');
      return true;
    } catch (e) {
      debugPrint('❌ Error checking delivery location: $e');
      customSnackBar(title: 'Error verifying your location');
      return false;
    }
  }

  /// Get Order Detail - FIXED for iOS with better timeout handling
  Future<void> getOrderDetail(int id) async {
    debugPrint('🔍 ========== Getting Order Detail for ID: $id ==========');

    try {
      isLoading(true);
      debugPrint('📡 Making API call...');

      // Get location first with timeout
      LatLng? location;
      try {
        location = await PermissionHelper.getCurrentLocationIfPermitted(
          onError: (msg) {
            debugPrint('⚠️ Location error: $msg');
            customSnackBar(title: msg);
          },
        ).timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            debugPrint('⏱️ Location request timeout');
            return null;
          },
        );
      } catch (e) {
        debugPrint('⚠️ Location fetch error: $e');
      }

      currentLocation = location;
      debugPrint('📍 Current location: $currentLocation');

      // Get order detail with longer timeout for iOS
      final response = await OrderRepository().getOrderDetailRepo(id).timeout(
        const Duration(seconds: 60), // Increased timeout for iOS
        onTimeout: () {
          debugPrint('⏱️ API request timeout after 60 seconds');
          throw Exception(
              'Request timeout - Please check your internet connection');
        },
      );

      debugPrint('📥 Response received');

      final jsonData = jsonDecode(response.toString());
      debugPrint('📦 Status Code: ${jsonData['status_code']}');

      if (jsonData['status_code'] == 200) {
        debugPrint('✅ Status 200 - Parsing order data...');

        try {
          SingleOrderDetailModel orderData =
              SingleOrderDetailModel.fromJson(jsonData);
          order.value = orderData.data;

          if (order.value == null) {
            debugPrint('❌ Order data is null after parsing');
            customSnackBar(title: 'Failed to load order details');
            return;
          }

          debugPrint('✅ Order parsed successfully');
          debugPrint('🏪 Restaurant: ${order.value?.vehicle?.name ?? 'N/A'}');
          debugPrint(
              '📍 Pickup: ${order.value?.pickupLat}, ${order.value?.pickupLong}');
          debugPrint(
              '📍 Delivery: ${order.value?.deliveryLat}, ${order.value?.deliveryLong}');

          // Setup map data asynchronously without blocking
          if (_validateCoordinates()) {
            debugPrint('✅ Coordinates valid - Setting up map...');
            // Don't await - let it run in background
            _setupMapDataAsync().catchError((e) {
              debugPrint('⚠️ Map setup error (non-blocking): $e');
            });
          } else {
            debugPrint('⚠️ Invalid coordinates - Skipping map setup');
            // Still show the order details even if map can't be shown
            update(['order_map']);
          }
        } catch (parseError, stackTrace) {
          debugPrint('❌ Error parsing order data: $parseError');
          debugPrint('StackTrace: $stackTrace');
          customSnackBar(title: 'Error parsing order data');
        }
      } else {
        debugPrint('❌ API returned error: ${jsonData['message']}');
        customSnackBar(title: jsonData['message'].toString());
      }
    } catch (e, stackTrace) {
      debugPrint('❌ ========== Error in getOrderDetail ==========');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');

      // More specific error messages
      String errorMsg = "Failed to load order";
      if (e.toString().contains('timeout')) {
        errorMsg = "Request timeout - Please check your internet connection";
      } else if (e.toString().contains('SocketException')) {
        errorMsg = "Network error - Please check your connection";
      }

      customSnackBar(title: errorMsg);
    } finally {
      isLoading(false);
      debugPrint('🏁 getOrderDetail completed - isLoading: ${isLoading.value}');
    }
  }

  /// Validate if coordinates are present and valid
  bool _validateCoordinates() {
    if (order.value == null) {
      debugPrint('❌ Order is null');
      return false;
    }

    final pickupLat = order.value!.pickupLat;
    final pickupLong = order.value!.pickupLong;
    final deliveryLat = order.value!.deliveryLat;
    final deliveryLong = order.value!.deliveryLong;

    debugPrint('🔍 Validating coordinates:');
    debugPrint('   Pickup: $pickupLat, $pickupLong');
    debugPrint('   Delivery: $deliveryLat, $deliveryLong');
    debugPrint('   Current: $currentLocation');

    if (pickupLat == null ||
        pickupLong == null ||
        deliveryLat == null ||
        deliveryLong == null) {
      debugPrint('❌ Some coordinates are null');
      return false;
    }

    final lat = double.tryParse(pickupLat);
    final lng = double.tryParse(pickupLong);
    final dLat = double.tryParse(deliveryLat);
    final dLng = double.tryParse(deliveryLong);

    if (lat == null || lng == null || dLat == null || dLng == null) {
      debugPrint('❌ Failed to parse coordinates');
      return false;
    }

    if (lat == 0 || lng == 0 || dLat == 0 || dLng == 0) {
      debugPrint('❌ Coordinates are zero');
      return false;
    }

    debugPrint('✅ All coordinates are valid');
    return true;
  }

  var isAcceptOrder = false.obs;

  /// Accept Order with Geofencing
  Future<void> acceptOrder({
    String? id,
    String? status,
    String? orderType,
    String? instructions,
    int? moreJobs,
    List<File?>? image,
  }) async {
    debugPrint('🔄 ========== Accepting Order ==========');

    if (isAcceptOrder.value) {
      debugPrint('⚠️ Already processing order acceptance');
      return;
    }

    try {
      isAcceptOrder(true);

      // Check geofencing based on status
      if (status == 'picked_up') {
        debugPrint('🔍 Checking if driver is at pickup location...');
        final bool isAtPickup = await isDriverAtPickupLocation();
        if (!isAtPickup) {
          debugPrint('❌ Driver not at pickup location');
          return;
        }
        debugPrint('✅ Driver is at pickup location');
      } else if (status == 'completed') {
        debugPrint('🔍 Checking if driver is at delivery location...');
        final bool isAtDelivery = await isDriverAtDeliveryLocation();
        if (!isAtDelivery) {
          debugPrint('❌ Driver not at delivery location');
          return;
        }
        debugPrint('✅ Driver is at delivery location');
      }

      final LatLng? latLng =
          await PermissionHelper.getCurrentLocationIfPermitted(
        onError: (msg) => customSnackBar(title: msg),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          debugPrint('⏱️ Location timeout');
          return null;
        },
      );

      if (latLng == null) {
        customSnackBar(title: 'Location permission required');
        return;
      }

      Map<String, String> formData = {};
      formData['lat'] = latLng.latitude.toString();
      formData['lng'] = latLng.longitude.toString();

      if (id != null) formData['order_id'] = id.toString();
      if (status != null) formData['status'] = status.toString();
      if (orderType != null) formData['order_type'] = orderType.toString();
      if (instructions != null)
        formData['instructions'] = instructions.toString();

      if (image != null && image.isNotEmpty) {
        for (int i = 0; i < image.length; i++) {
          if (image[i] != null) {
            formData['image[$i]'] = image[i]!.path;
          }
        }
      }

      debugPrint("📤 Form Data: $formData");

      final response = await OrderRepository().updateOrderStatus(formData);
      debugPrint("📥 Response status: ${response.statusCode}");
      final jsonData = await response.data;

      if (jsonData['status_code'] == 200) {
        customSnackBar(title: 'Order ${status ?? 'updated'} successfully');

        // Mark navigating away to prevent home controller from interfering
        if (Get.isRegistered<HomeController>()) {
          final homeCtrl = Get.find<HomeController>();
          homeCtrl.markNavigatingAway();
          homeCtrl.clearData();
          debugPrint('✅ HomeController: Data cleared');
        }

        if (status == 'completed') {
          debugPrint('🔄 Navigating to Dashboard - Order Completed');
          await Get.offAllNamed(
            Routes.dashBoard,
            arguments: {
              "index": moreJobs != null && moreJobs > 1 ? 1 : 0,
            },
          );
        } else if (status == 'picked_up') {
          debugPrint('✅ Order picked up - Staying on screen');
          // Just return, don't navigate
          return;
        } else {
          debugPrint('🔄 Navigating to Dashboard - Status: $status');
          await Get.offAllNamed(
            Routes.dashBoard,
            arguments: {
              "index": 1,
            },
          );
        }
      } else {
        debugPrint('❌ Error: ${jsonData['message']}');
        customSnackBar(title: jsonData['message'].toString());
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Error: $e');
      debugPrint('StackTrace: $stackTrace');
      customSnackBar(title: "Failed to update order");
    } finally {
      isAcceptOrder(false);
    }
  }

  var isMapLoading = false.obs;

  Future<void> _setupMapDataAsync() async {
    isMapLoading(true);
    try {
      await _setupMapData();
    } catch (e) {
      debugPrint('❌ Error in _setupMapDataAsync: $e');
    } finally {
      isMapLoading(false);
    }
  }

  Future<void> _setupMapData() async {
    debugPrint('🗺️ ========== Setting up map data ==========');

    try {
      if (!_validateCoordinates()) {
        debugPrint('❌ Invalid coordinates, aborting map setup');
        return;
      }

      markers.clear();

      final double? lat = double.tryParse(order.value!.pickupLat!);
      final double? lng = double.tryParse(order.value!.pickupLong!);
      final double? dLat = double.tryParse(order.value!.deliveryLat!);
      final double? dLng = double.tryParse(order.value!.deliveryLong!);

      if (lat == null || lng == null || dLat == null || dLng == null) {
        debugPrint('❌ Failed to parse coordinates in _setupMapData');
        return;
      }

      final pickup = LatLng(lat, lng);
      final dropoff = LatLng(dLat, dLng);

      final distance = _calculateDistance(pickup, dropoff);
      debugPrint('📏 Distance: ${distance.toStringAsFixed(2)} km');

      final bool logoNull = order.value!.vehicle!.logo == null;
      final String restMarker = logoNull
          ? AppImages.restIcon
          : (ApiConstant.imageBaseUrl + order.value!.vehicle!.logo!);

      debugPrint('🎨 Creating markers...');

      // Add current location marker only if available
      if (currentLocation != null) {
        final currentMarker =
            await getCustomMarker(imagePath: AppImages.navigationIcon);
        markers.add(Marker(
          markerId: const MarkerId('current'),
          position: currentLocation!,
          icon: currentMarker,
          infoWindow: const InfoWindow(title: 'You'),
        ));
      }

      // Add pickup marker
      final pickupMarker = await getCustomMarker(
        imagePath: restMarker,
        isNetworkImage: !logoNull,
      );
      markers.add(Marker(
        markerId: const MarkerId('pickup'),
        position: pickup,
        icon: pickupMarker,
        infoWindow: InfoWindow(title: order.value!.vehicle!.name),
      ));

      // Add dropoff marker
      final dropoffMarker = await getCustomMarker(imagePath: AppImages.homePng);
      markers.add(Marker(
        markerId: const MarkerId('dropoff'),
        position: dropoff,
        icon: dropoffMarker,
        infoWindow: const InfoWindow(title: 'Drop-off Location'),
      ));

      debugPrint('✅ ${markers.length} markers added');

      // Create polylines only if current location is available
      if (currentLocation != null) {
        debugPrint('🛣️ Creating polylines...');
        await _createOptimizedPolylines([currentLocation!, pickup, dropoff]);
      } else {
        debugPrint('⚠️ Skipping polylines - no current location');
        // Create simple line between pickup and dropoff
        await _createOptimizedPolylines([pickup, dropoff]);
      }

      debugPrint('📐 Fitting bounds...');
      _fitBoundsToMarkers();

      debugPrint('✅ Map setup complete');
      update(['order_map']);
    } catch (e, stackTrace) {
      debugPrint('❌ Map setup error: $e');
      debugPrint('StackTrace: $stackTrace');
      // Don't show error snackbar - map is optional
    }
  }

  Future<void> _createOptimizedPolylines(List<LatLng> waypoints) async {
    polylines.clear();

    for (var i = 0; i < waypoints.length - 1; i++) {
      try {
        final start = waypoints[i];
        final end = waypoints[i + 1];
        final distance = _calculateDistance(start, end);

        List<LatLng> routePoints;

        if (distance > MAX_DISTANCE_KM) {
          routePoints = [start, end];
        } else if (distance < 1.0) {
          routePoints = [start, end];
        } else {
          try {
            final rawPoints =
                await DirectionsService.getRouteCoordinatesFromDirectionsApi(
                        start, end)
                    .timeout(
              const Duration(seconds: 5),
              onTimeout: () => <LatLng>[],
            );

            if (rawPoints.isEmpty) {
              routePoints = [start, end];
            } else {
              routePoints = _optimizePolylinePoints(rawPoints);
            }
          } catch (e) {
            debugPrint('Error getting route from API: $e');
            routePoints = [start, end];
          }
        }

        if (routePoints.isNotEmpty) {
          polylines.add(
            Polyline(
              polylineId: PolylineId('route_$i'),
              points: routePoints,
              color: AppColors.PRIMARY_COLOR,
              width: 4,
              patterns: distance > MAX_DISTANCE_KM
                  ? [PatternItem.dash(10), PatternItem.gap(5)]
                  : [],
            ),
          );
        }
      } catch (e) {
        debugPrint('Error creating polyline segment $i: $e');
      }
    }
  }

  List<LatLng> _optimizePolylinePoints(List<LatLng> points) {
    if (points.length <= MAX_POLYLINE_POINTS) {
      return points;
    }

    if (points.length > MAX_POLYLINE_POINTS * 2) {
      points = _uniformSample(points, MAX_POLYLINE_POINTS * 2);
    }

    final optimized = _douglasPeucker(points, SIMPLIFICATION_TOLERANCE);

    if (optimized.length > MAX_POLYLINE_POINTS) {
      return _uniformSample(optimized, MAX_POLYLINE_POINTS);
    }

    return optimized;
  }

  List<LatLng> _douglasPeucker(List<LatLng> points, double tolerance) {
    if (points.length < 3) return points;

    double maxDistance = 0;
    int index = 0;

    for (int i = 1; i < points.length - 1; i++) {
      double distance =
          _perpendicularDistance(points[i], points[0], points.last);
      if (distance > maxDistance) {
        index = i;
        maxDistance = distance;
      }
    }

    List<LatLng> result = [];

    if (maxDistance > tolerance) {
      List<LatLng> recResults1 =
          _douglasPeucker(points.sublist(0, index + 1), tolerance);
      List<LatLng> recResults2 =
          _douglasPeucker(points.sublist(index), tolerance);

      result.addAll(recResults1.sublist(0, recResults1.length - 1));
      result.addAll(recResults2);
    } else {
      result = [points.first, points.last];
    }

    return result;
  }

  double _perpendicularDistance(
      LatLng point, LatLng lineStart, LatLng lineEnd) {
    double A = point.latitude - lineStart.latitude;
    double B = point.longitude - lineStart.longitude;
    double C = lineEnd.latitude - lineStart.latitude;
    double D = lineEnd.longitude - lineStart.longitude;

    double dot = A * C + B * D;
    double lenSq = C * C + D * D;

    if (lenSq == 0) return sqrt(A * A + B * B);

    double param = dot / lenSq;

    double xx, yy;
    if (param < 0) {
      xx = lineStart.latitude;
      yy = lineStart.longitude;
    } else if (param > 1) {
      xx = lineEnd.latitude;
      yy = lineEnd.longitude;
    } else {
      xx = lineStart.latitude + param * C;
      yy = lineStart.longitude + param * D;
    }

    double dx = point.latitude - xx;
    double dy = point.longitude - yy;
    return sqrt(dx * dx + dy * dy);
  }

  List<LatLng> _uniformSample(List<LatLng> points, int maxPoints) {
    if (points.length <= maxPoints) return points;

    List<LatLng> sampled = [points.first];
    double step = (points.length - 1) / (maxPoints - 1);

    for (int i = 1; i < maxPoints - 1; i++) {
      int index = (i * step).round();
      sampled.add(points[index]);
    }

    sampled.add(points.last);
    return sampled;
  }

  double _calculateDistance(LatLng point1, LatLng point2) {
    const double earthRadius = 6371;

    double lat1Rad = point1.latitude * pi / 180;
    double lat2Rad = point2.latitude * pi / 180;
    double deltaLatRad = (point2.latitude - point1.latitude) * pi / 180;
    double deltaLngRad = (point2.longitude - point1.longitude) * pi / 180;

    double a = sin(deltaLatRad / 2) * sin(deltaLatRad / 2) +
        cos(lat1Rad) *
            cos(lat2Rad) *
            sin(deltaLngRad / 2) *
            sin(deltaLngRad / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  Future<BitmapDescriptor> getCustomMarker({
    required String imagePath,
    bool isNetworkImage = false,
    bool useCache = true,
  }) async {
    if (useCache && _markerCache.containsKey(imagePath)) {
      return _markerCache[imagePath]!;
    }

    try {
      final Uint8List uint8Icon =
          await HelperFunctions().getCircularMarkerWithNestedImage(
        nestedImagePath: imagePath,
        isNetworkImage: isNetworkImage,
        markerSize: markerOutputSize,
        backgroundColor: Colors.white,
        borderColor: AppColors.PRIMARY_COLOR,
        borderWidth: markerBorderWidth,
        padding: markerPadding,
      );

      final descriptor = BitmapDescriptor.bytes(uint8Icon);

      if (useCache) {
        _markerCache[imagePath] = descriptor;
      }

      return descriptor;
    } catch (e) {
      debugPrint('Error creating custom marker: $e');
      return BitmapDescriptor.defaultMarker;
    }
  }

  void _fitBoundsToMarkers() {
    if (markers.isEmpty || mapController.value == null) {
      debugPrint('⚠️ Cannot fit bounds: markers empty or controller null');
      return;
    }

    try {
      final latitudes = markers.map((m) => m.position.latitude).toList();
      final longitudes = markers.map((m) => m.position.longitude).toList();

      final bounds = LatLngBounds(
        southwest: LatLng(latitudes.reduce(min), longitudes.reduce(min)),
        northeast: LatLng(latitudes.reduce(max), longitudes.reduce(max)),
      );

      mapController.value!
          .animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
      debugPrint('✅ Bounds fitted');
    } catch (e) {
      debugPrint('❌ Error fitting bounds: $e');
    }
  }

  /// Get Active Order - Keep this for home screen functionality
  Future<void> getActiveOrder() async {
    // Prevent concurrent calls
    if (_isProcessingActiveOrder) {
      debugPrint('⚠️ getActiveOrder already in progress, skipping...');
      return;
    }

    _isProcessingActiveOrder = true;

    try {
      debugPrint('🔵 Starting getActiveOrder...');

      final LatLng? latLng =
          await PermissionHelper.getCurrentLocationIfPermitted(
        onError: (msg) {
          customSnackBar(title: msg);
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          debugPrint('⚠️ Location permission timeout');
          return null;
        },
      );

      if (latLng == null) {
        debugPrint('⚠️ Location permission denied');
        _updateManifestItems([]);
        return;
      }

      final response = await OrderRepository().getActiveOrderRepo({
        "lat": latLng.latitude.toString(),
        "lng": latLng.longitude.toString(),
      }).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          debugPrint('⚠️ API request timeout');
          return null;
        },
      );

      if (response == null) {
        debugPrint('⚠️ No response from server');
        _updateManifestItems([]);
        return;
      }

      final jsonData = jsonDecode(response.toString());
      if (jsonData is! Map<String, dynamic>) {
        debugPrint('⚠️ Invalid response format');
        _updateManifestItems([]);
        return;
      }

      final newOrderModel = home.NewOrderModel.fromJson(jsonData);
      final statusCode = newOrderModel.statusCode;
      final message = newOrderModel.message ?? 'Unknown error';

      switch (statusCode) {
        case 200:
          if (newOrderModel.data?.isNotEmpty ?? false) {
            final orders = newOrderModel.data!;
            debugPrint("✅ Successfully loaded ${orders.length} active orders");

            order.value = orders.first;

            // Update manifest items
            final manifestItems = orders
                .map((order) => ManifestItem(
                      statusCode: statusCode,
                      message: message,
                      data: order,
                    ))
                .toList();

            _updateManifestItems(manifestItems);
          } else {
            debugPrint("ℹ️ No active orders found");
            order.value = null;
            _updateManifestItems([]);
          }
          break;

        case 401:
          customSnackBar(title: "Session expired. Please log in again.");
          order.value = null;
          _updateManifestItems([]);
          break;

        case 404:
          debugPrint("404: $message");
          order.value = null;
          _updateManifestItems([]);
          break;

        default:
          customSnackBar(title: message);
          order.value = null;
          _updateManifestItems([]);
          break;
      }
    } catch (e, stackTrace) {
      debugPrint('══════ getActiveOrder Error ══════');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');

      customSnackBar(title: 'Something went wrong. Please try again.');
      order.value = null;
      _updateManifestItems([]);
    } finally {
      _isProcessingActiveOrder = false;
      debugPrint('✅ getActiveOrder completed');
    }
  }

  /// Helper method to safely update ManifestController
  void _updateManifestItems(List<ManifestItem> items) {
    try {
      if (Get.isRegistered<ManifestController>()) {
        final manifestCtrl = Get.find<ManifestController>();
        manifestCtrl.manifestItems.value = items;
        debugPrint('✅ Updated ManifestController with ${items.length} items');
      }
    } catch (e) {
      debugPrint('⚠️ Error updating ManifestController: $e');
    }
  }

  @override
  void onClose() {
    debugPrint('🗑️ OrderDetailsController: onClose');
    _markerCache.clear();
    mapController.value?.dispose();
    super.onClose();
  }
}
