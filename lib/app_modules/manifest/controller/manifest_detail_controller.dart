import 'package:dropper/app_modules/manifest/model/manifest_model.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/services/directions_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ManifestDetailController extends GetxController {
  final ManifestItem manifestItem;

  // Loading states
  final RxBool isLoading = true.obs;
  final RxBool isImagePicking = false.obs;
  final RxBool isProcessingArrival = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxBool isMapReady = false.obs; // NEW: Track map initialization

  // Map related
  final RxSet<Marker> markers = <Marker>{}.obs;
  final Rx<LatLng?> currentLocation = Rx<LatLng?>(null);
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final RxString distance = ''.obs;
  final RxString duration = ''.obs;
  final RxBool isCalculatingRoute = false.obs;
  GoogleMapController? mapController;

  // Marker configuration
  double markerOutputSize = 80.0;
  double markerBorderWidth = 3.0;
  double markerPadding = 10.0;
  var mapHeight = (Get.height * 0.65).obs;
  final LatLng lahoreCityCenter = const LatLng(31.5204, 74.3587);
  static const MethodChannel _channel = MethodChannel('location_settings');

  // State management
  final RxBool _isDropOff = false.obs;
  final RxBool _isConfirm = false.obs;

  ManifestDetailController({required this.manifestItem});

  @override
  void onInit() {
    super.onInit();
    debugPrint(
        '🔄 ManifestDetailController initializing for item: ${manifestItem.data?.id}');
    _initializeController();
  }

  Future<void> _initializeController() async {
    try {
      isLoading.value = true;

      // Get location first
      await getCurrentLocation();

      // Pre-setup markers (but don't trigger map updates yet)
      await _prepareMapData();

      debugPrint('✅ Controller initialized successfully');
      isLoading.value = false;
    } catch (e) {
      debugPrint('❌ Error initializing controller: $e');
      customSnackBar(title: 'Failed to initialize: $e');
      isLoading.value = false;
    }
  }

  // NEW: Prepare map data without triggering reactive updates
  Future<void> _prepareMapData() async {
    try {
      debugPrint('🔄 Preparing map data...');

      final Set<Marker> newMarkers = <Marker>{};
      final Set<Polyline> newPolylines = <Polyline>{};

      // Create all markers
      await _createMarkers(newMarkers);

      // Create all polylines
      await _createPolylines(newPolylines);

      // Assign all at once (single update)
      markers.value = newMarkers;
      polylines.value = newPolylines;

      debugPrint(
          '✅ Map data prepared: ${newMarkers.length} markers, ${newPolylines.length} polylines');
    } catch (e) {
      debugPrint('❌ Error preparing map data: $e');
    }
  }

  // Image picking with proper loading state
  Future<String?> pickImage({required String source}) async {
    try {
      isImagePicking.value = true;
      update(['detail_map', 'image_picker']);

      debugPrint('📸 Starting image pick from: $source');

      await Future.delayed(const Duration(milliseconds: 500));

      return null;
    } catch (e) {
      debugPrint('❌ Error picking image: $e');
      customSnackBar(title: 'Failed to pick image: $e');
      return null;
    } finally {
      isImagePicking.value = false;
      update(['detail_map', 'image_picker']);
      debugPrint('✅ Image picking completed');
    }
  }

  Future<void> handleArrivedAtPickup() async {
    if (isProcessingArrival.value) {
      debugPrint('⚠️ Already processing arrival');
      return;
    }

    try {
      isProcessingArrival.value = true;
      update(['detail_map']);

      debugPrint(
          '📍 Processing arrival at pickup for item: ${manifestItem.data?.id}');

      await Future.delayed(const Duration(milliseconds: 300));

      if (!_isDropOff.value) {
        debugPrint('✅ Marking as arrived at pickup');
        _isDropOff.value = true;
        _isConfirm.value = true;

        storageBox.write(
          '${manifestItem.data?.id}',
          manifestItem.data?.toJson(),
        );

        customSnackBar(
          title: 'Successfully marked arrival',
        );
      }
    } catch (e) {
      debugPrint('❌ Error handling arrival: $e');
      customSnackBar(title: 'Failed to process arrival: $e');
    } finally {
      isProcessingArrival.value = false;
      update(['detail_map']);
      debugPrint('✅ Arrival processing completed');
    }
  }

  Future<void> handleArrivedAtDelivery() async {
    if (isProcessingArrival.value) {
      debugPrint('⚠️ Already processing arrival');
      return;
    }

    try {
      isProcessingArrival.value = true;
      update(['detail_map']);

      debugPrint(
          '📍 Processing arrival at delivery for item: ${manifestItem.data?.id}');

      await Future.delayed(const Duration(milliseconds: 300));

      if (!_isDropOff.value) {
        debugPrint('✅ Marking as arrived at delivery');
        _isDropOff.value = true;
        _isConfirm.value = true;

        storageBox.write(
          '${manifestItem.data?.id}',
          manifestItem.data?.toJson(),
        );

        customSnackBar(
          title: 'Successfully marked arrival',
        );
      }
    } catch (e) {
      debugPrint('❌ Error handling delivery arrival: $e');
      customSnackBar(title: 'Failed to process arrival: $e');
    } finally {
      isProcessingArrival.value = false;
      update(['detail_map']);
      debugPrint('✅ Delivery arrival processing completed');
    }
  }

  // MODIFIED: Separated marker creation logic
  Future<void> _createMarkers(Set<Marker> newMarkers) async {
    try {
      debugPrint('🔄 Creating markers...');

      // Current location marker
      if (currentLocation.value != null) {
        final Uint8List currentLocationMarker =
            await HelperFunctions().getCircularMarkerWithNestedImage(
          nestedImagePath: AppImages.navigationIcon,
          isNetworkImage: false,
          markerSize: markerOutputSize,
          backgroundColor: Colors.white,
          borderColor: AppColors.PRIMARY_COLOR,
          borderWidth: markerBorderWidth,
          padding: markerPadding,
        );

        newMarkers.add(
          Marker(
            markerId: const MarkerId('current_location'),
            position: currentLocation.value!,
            icon: BitmapDescriptor.fromBytes(currentLocationMarker),
            infoWindow: const InfoWindow(title: 'Current Location'),
          ),
        );
        debugPrint('✅ Current location marker added');
      }

      // Delivery marker
      if (manifestItem.data?.deliveryLat != null &&
          manifestItem.data?.deliveryLong != null) {
        final double? lat = double.tryParse(manifestItem.data!.deliveryLat!);
        final double? lng = double.tryParse(manifestItem.data!.deliveryLong!);

        if (lat != null && lng != null) {
          final Uint8List deliveryMarker =
              await HelperFunctions().getCircularMarkerWithNestedImage(
            nestedImagePath: AppImages.homePng,
            isNetworkImage: false,
            markerSize: markerOutputSize,
            backgroundColor: Colors.white,
            borderColor: AppColors.PRIMARY_COLOR,
            borderWidth: markerBorderWidth,
            padding: markerPadding,
          );

          newMarkers.add(
            Marker(
              markerId: MarkerId('delivery_${manifestItem.data!.id}'),
              position: LatLng(lat, lng),
              icon: BitmapDescriptor.fromBytes(deliveryMarker),
            ),
          );
          debugPrint('✅ Delivery marker added');
        }
      }

      // Pickup marker
      if (manifestItem.data?.pickupLat != null &&
          manifestItem.data?.pickupLong != null) {
        final double? lat = double.tryParse(manifestItem.data!.pickupLat!);
        final double? lng = double.tryParse(manifestItem.data!.pickupLong!);

        if (lat != null && lng != null) {
          BitmapDescriptor pickupIcon;

          try {
            final logoUrl = manifestItem.data!.vehicle?.logo ?? '';
            final fullLogoUrl =
                logoUrl.isNotEmpty && !logoUrl.startsWith('http')
                    ? ApiConstant.imageBaseUrl + logoUrl
                    : logoUrl;

            final Uint8List pickupMarker = await HelperFunctions()
                .getCircularMarkerWithNestedImage(
                  nestedImagePath:
                      fullLogoUrl.isNotEmpty ? fullLogoUrl : AppImages.restIcon,
                  isNetworkImage: fullLogoUrl.isNotEmpty,
                  markerSize: markerOutputSize,
                  backgroundColor: Colors.white,
                  borderColor: AppColors.PRIMARY_COLOR,
                  borderWidth: markerBorderWidth,
                  padding: markerPadding,
                )
                .timeout(const Duration(seconds: 10));

            pickupIcon = BitmapDescriptor.fromBytes(pickupMarker);
          } catch (e) {
            debugPrint('⚠️ Failed to load pickup logo: $e');
            final Uint8List defaultMarker =
                await HelperFunctions().getCircularMarkerWithNestedImage(
              nestedImagePath: AppImages.restIcon,
              isNetworkImage: false,
              markerSize: markerOutputSize,
              backgroundColor: Colors.white,
              borderColor: AppColors.PRIMARY_COLOR,
              borderWidth: markerBorderWidth,
              padding: markerPadding,
            );
            pickupIcon = BitmapDescriptor.fromBytes(defaultMarker);
          }

          newMarkers.add(
            Marker(
              markerId: MarkerId('pickup_${manifestItem.data!.id}'),
              position: LatLng(lat, lng),
              icon: pickupIcon,
            ),
          );
          debugPrint('✅ Pickup marker added');
        }
      }
      // Fallback marker
      if (newMarkers.isEmpty) {
        final Uint8List defaultMarker =
            await HelperFunctions().getCircularMarkerWithNestedImage(
          nestedImagePath: AppImages.restIcon,
          isNetworkImage: false,
          markerSize: markerOutputSize,
          backgroundColor: Colors.white,
          borderColor: AppColors.PRIMARY_COLOR,
          borderWidth: markerBorderWidth,
          padding: markerPadding,
        );

        newMarkers.add(
          Marker(
            markerId: MarkerId('default_${manifestItem.data?.id ?? 'unknown'}'),
            position: lahoreCityCenter,
            icon: BitmapDescriptor.fromBytes(defaultMarker),
            infoWindow: const InfoWindow(
              title: 'Default Location',
              snippet: 'No location data available',
            ),
          ),
        );
        debugPrint('✅ Default marker added');
      }
    } catch (e) {
      debugPrint('❌ Error creating markers: $e');
    }
  }

  // MODIFIED: Separated polyline creation logic
  Future<void> _createPolylines(Set<Polyline> newPolylines) async {
    try {
      debugPrint('🛤️ Creating polylines...');

      LatLng? pickupLocation;
      LatLng? deliveryLocation;

      if (manifestItem.data?.pickupLat != null &&
          manifestItem.data?.pickupLong != null) {
        final double? lat = double.tryParse(manifestItem.data!.pickupLat!);
        final double? lng = double.tryParse(manifestItem.data!.pickupLong!);
        if (lat != null && lng != null) {
          pickupLocation = LatLng(lat, lng);
        }
      }

      if (manifestItem.data?.deliveryLat != null &&
          manifestItem.data?.deliveryLong != null) {
        final double? lat = double.tryParse(manifestItem.data!.deliveryLat!);
        final double? lng = double.tryParse(manifestItem.data!.deliveryLong!);
        if (lat != null && lng != null) {
          deliveryLocation = LatLng(lat, lng);
        }
      }

      // Create route from pickup to delivery
      if (pickupLocation != null && deliveryLocation != null) {
        await _addRoutePolyline(
          pickupLocation,
          deliveryLocation,
          'route',
          AppColors.PRIMARY_COLOR,
          newPolylines,
        );
      }
      // Current to pickup
      else if (currentLocation.value != null && pickupLocation != null) {
        await _addRoutePolyline(
          currentLocation.value!,
          pickupLocation,
          'to_pickup',
          Colors.blue,
          newPolylines,
        );
      }
      // Current to delivery
      else if (currentLocation.value != null && deliveryLocation != null) {
        await _addRoutePolyline(
          currentLocation.value!,
          deliveryLocation,
          'to_delivery',
          Colors.green,
          newPolylines,
        );
      }

      debugPrint('✅ Created ${newPolylines.length} polylines');
    } catch (e) {
      debugPrint('❌ Error creating polylines: $e');
    }
  }

  Future<void> _addRoutePolyline(
    LatLng start,
    LatLng end,
    String idPrefix,
    Color color,
    Set<Polyline> polylineSet,
  ) async {
    try {
      debugPrint('🛤️ Fetching route from $start to $end');
      final List<LatLng> routePoints =
          await DirectionsService.getRouteCoordinatesFromDirectionsApi(
              start, end);

      if (routePoints.isNotEmpty) {
        polylineSet.add(
          Polyline(
            polylineId:
                PolylineId('${idPrefix}_${manifestItem.data?.id ?? "unknown"}'),
            points: routePoints,
            color: color,
            width: 5,
            jointType: JointType.round,
            endCap: Cap.roundCap,
            startCap: Cap.roundCap,
          ),
        );
        debugPrint(
            '✅ Created route polyline with ${routePoints.length} points');
      }
    } catch (e) {
      debugPrint('⚠️ Route fetch failed, creating direct line: $e');
      polylineSet.add(
        Polyline(
          polylineId: PolylineId(
              'direct_${idPrefix}_${manifestItem.data?.id ?? "unknown"}'),
          points: [start, end],
          color: color.withOpacity(0.7),
          width: 4,
          patterns: [PatternItem.dash(15), PatternItem.gap(10)],
        ),
      );
    }
  }

  // MODIFIED: Simplified onMapCreated
  void onMapCreated(GoogleMapController controller) async {
    try {
      debugPrint('🗺️ Map created');
      mapController = controller;

      // Mark map as ready
      isMapReady.value = true;

      // Small delay for map to settle
      await Future.delayed(const Duration(milliseconds: 300));

      // Focus camera on relevant points
      await _focusCamera(controller);

      debugPrint('✅ Map initialization completed');
    } catch (e) {
      debugPrint('❌ Error in onMapCreated: $e');
    }
  }

  // NEW: Separate camera focusing logic
  Future<void> _focusCamera(GoogleMapController controller) async {
    try {
      List<LatLng> relevantPoints = [];

      if (manifestItem.data?.pickupLat != null &&
          manifestItem.data?.pickupLong != null) {
        final double? lat = double.tryParse(manifestItem.data!.pickupLat!);
        final double? lng = double.tryParse(manifestItem.data!.pickupLong!);
        if (lat != null && lng != null) {
          relevantPoints.add(LatLng(lat, lng));
        }
      }

      if (manifestItem.data?.deliveryLat != null &&
          manifestItem.data?.deliveryLong != null) {
        final double? lat = double.tryParse(manifestItem.data!.deliveryLat!);
        final double? lng = double.tryParse(manifestItem.data!.deliveryLong!);
        if (lat != null && lng != null) {
          relevantPoints.add(LatLng(lat, lng));
        }
      }

      for (final polyline in polylines) {
        relevantPoints.addAll(polyline.points);
      }

      if (relevantPoints.isNotEmpty) {
        final bounds = _boundsFromLatLngList(relevantPoints);
        await controller.animateCamera(
          CameraUpdate.newLatLngBounds(bounds, 100.0),
        );
        debugPrint('✅ Camera focused on bounds');
      } else {
        await controller.animateCamera(
          CameraUpdate.newLatLngZoom(lahoreCityCenter, 12),
        );
        debugPrint('✅ Camera focused on city center');
      }
    } catch (e) {
      debugPrint('❌ Error focusing camera: $e');
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      debugPrint('📍 Getting current location...');

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await openLocationSettings();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          customSnackBar(title: 'location_permission_denied'.tr);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        customSnackBar(title: 'location_permission_permanently_denied'.tr);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      currentLocation.value = LatLng(position.latitude, position.longitude);
      debugPrint('✅ Current location set: ${currentLocation.value}');
    } catch (e) {
      debugPrint('❌ Error getting location: $e');
      customSnackBar(title: 'failed_to_get_location'.tr);
    }
  }

  Future<void> openLocationSettings() async {
    try {
      await _channel.invokeMethod('openLocationSettings');
    } on PlatformException catch (e) {
      debugPrint('❌ Error opening location settings: ${e.message}');
    }
  }

  LatLngBounds _boundsFromLatLngList(List<LatLng> points) {
    double? minLat, maxLat, minLng, maxLng;
    for (final point in points) {
      minLat = minLat == null ? point.latitude : min(minLat, point.latitude);
      maxLat = maxLat == null ? point.latitude : max(maxLat, point.latitude);
      minLng = minLng == null ? point.longitude : min(minLng, point.longitude);
      maxLng = maxLng == null ? point.longitude : max(maxLng, point.longitude);
    }
    return LatLngBounds(
      southwest: LatLng(minLat!, minLng!),
      northeast: LatLng(maxLat!, maxLng!),
    );
  }

  @override
  void onClose() {
    mapController?.dispose();
    debugPrint('🔴 ManifestDetailController disposed');
    super.onClose();
  }

  // Getters and Setters
  set setDropOff(bool value) {
    _isDropOff.value = value;
    if (!value) update();
  }

  bool get getDropOff => _isDropOff.value;

  set setConfirm(bool value) {
    _isConfirm.value = value;
    update();
  }

  bool get getConfirm => _isConfirm.value;
}
