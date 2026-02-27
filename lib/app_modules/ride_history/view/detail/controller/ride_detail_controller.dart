import 'dart:typed_data';

import 'package:dropper/app_modules/home/model/new_order_model.dart';
import 'package:dropper/utils/helpers/map_utils.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../utils/Constants/api_constant.dart';
import '../../../../../utils/Themes/AppColors.dart';
import '../../../../../utils/constants/app_images.dart';
import '../../../../../utils/helper_functions.dart';

class RideDetailsController extends GetxController {
  final NewOrder ride;

  RideDetailsController({required this.ride});

  // Observable properties
  final isLoading = true.obs;
  final markers = <Marker>{}.obs;
  final polylines = <Polyline>{}.obs;
  final mapController = Rx<GoogleMapController?>(null);
  var mapHeight = (Get.height * 0.65).obs;
  double markerOutputSize = 35.0;
  double markerBorderWidth = 2.0;
  double markerPadding = 2.0; //

  // Store geocoded coordinates
  LatLng? _pickupLatLng;
  LatLng? _dropoffLatLng;

  @override
  void onInit() {
    super.onInit();
    debugPrint('Initializing RideDetailsController for ride ${ride.id}');
    _setupMapData();
    // getOrderHistory();
  }

  @override
  void onClose() {
    debugPrint('Disposing RideDetailsController for ride ${ride.id}');
    mapController.value?.dispose();
    super.onClose();
  }

  // Initialize map controller
  void onMapCreated(GoogleMapController controller) {
    debugPrint('Map created for ride ${ride.id}');
    mapController.value = controller;
    // Ensure map updates after controller is set
    if (!isLoading.value && markers.isNotEmpty) {
      _fitBoundsToMarkers();
    }
  }

  // Setup markers and polylines
  Future<void> _setupMapData() async {
    isLoading.value = true;
    debugPrint('Setting up map data for ride ${ride.id}');
    final double? lat = double.tryParse(ride.pickupLat!);
    final double? lng = double.tryParse(ride.pickupLong!);
    final double? dLat = double.tryParse(ride.deliveryLat!);
    final double? dLng = double.tryParse(ride.deliveryLong!);
    // Clear previous state
    markers.clear();
    polylines.clear();
    final pickupLatLng = LatLng(
   lat!,
     lng!
      // ride.restaurant!.longitude ?? 0.0,
    );
    final dropoffLatLng = LatLng(
      dLat!,
          dLng!,
      // ride.deliveryLat ?? 0.0,
      // ride.deliveryLong ?? 0.0,
    );
    // Get coordinates - check if it's a MapRide with coordinates or geocode if needed
    // LatLng pickupLatLng;
    // if (ride is MapRide) {
    //   final mapRide = ride as MapRide;
    //   pickupLatLng = LatLng(mapRide.pickupLatitude, mapRide.pickupLongitude);
    //   debugPrint(
    //       'Using MapRide pickup coordinates: ${pickupLatLng.latitude}, ${pickupLatLng.longitude}');
    // } else {
    //   pickupLatLng = await _geocodeAddress(ride.restaurant!.address.toString());
    //   debugPrint(
    //       'Geocoded pickup address to: ${pickupLatLng.latitude}, ${pickupLatLng.longitude}');
    // }

    final newMarkers = <Marker>{};
    final Uint8List pickupMarker =
        await HelperFunctions().getCircularMarkerWithNestedImage(
      nestedImagePath: ride.vehicle!.logo == null
          ? AppImages.restIcon
          : ApiConstant.imageBaseUrl + ride.vehicle!.logo.toString(),
      // Your restaurant image
      isNetworkImage: ride.vehicle!.logo == null ? false : true,
      markerSize: markerOutputSize,
      backgroundColor: Colors.white,
      // White background for the circle
      borderColor: AppColors.PRIMARY_COLOR,
      // Orange border for pickup
      borderWidth: markerBorderWidth,
      padding: markerPadding,
      // borderRadius: 15.0, // Uncomment to make it a rounded square instead of circle
    );

    // final double? lat = double.tryParse(ride.pickupLat!);
    // final double? lng = double.tryParse(ride.pickupLong!);
    // Add pickup location marker
    newMarkers.add(
      Marker(
        markerId: MarkerId('pickup_${ride.id}'),
        position: LatLng(
           lat,
              lng,
          // ride.restaurant!.latitude ?? 0.0,
          // ride.restaurant!.longitude ?? 0.0,
        ),
        icon: BitmapDescriptor.bytes(pickupMarker),
        infoWindow: InfoWindow(
          title: 'Pickup Location',
          snippet: ride.pickupAddress.toString(),
        ),
      ),
    );

    // Add dropoff location marker and generate polyline if available

    if (ride.deliveryAddress!.isNotEmpty) {
      // if (ride is MapRide) {
      //   final mapRide = ride as MapRide;
      //   dropoffLatLng =
      //       LatLng(mapRide.dropoffLatitude, mapRide.dropoffLongitude);
      //   debugPrint(
      //       'Using MapRide dropoff coordinates: ${dropoffLatLng.latitude}, ${dropoffLatLng.longitude}');
      // } else {
      //   dropoffLatLng =
      //       await _geocodeAddress(ride.restaurant!.address.toString());
      //   debugPrint(
      //       'Geocoded dropoff address to: ${dropoffLatLng.latitude}, ${dropoffLatLng.longitude}');
      // }
      final Uint8List dropoffMArker =
          await HelperFunctions().getCircularMarkerWithNestedImage(
        nestedImagePath: AppImages.homePng,

        // Your restaurant image
        isNetworkImage: false,
        markerSize: markerOutputSize,
        backgroundColor: Colors.white,
        // White background for the circle
        borderColor: AppColors.PRIMARY_COLOR,
        // Orange border for pickup
        borderWidth: markerBorderWidth,
        padding: markerPadding,
        // borderRadius: 15.0, // Uncomment to make it a rounded square instead of circle
      );
      newMarkers.add(
        Marker(
          markerId: MarkerId('dropoff_${ride.id}'),
          position: LatLng(
            dLat!,
               dLng
           // ride.dLng ?? 0.0,
          ),
          icon: BitmapDescriptor.bytes(dropoffMArker),
          infoWindow: InfoWindow(
            title: 'Dropoff Location',
            snippet: ride.deliveryAddress!.toString(),
          ),
        ),
      );

      // Generate polyline
      try {
        debugPrint('Generating polyline for ride ${ride.id}');

        final routePoints =
            await MapUtils.getRouteCoordinates(pickupLatLng, dropoffLatLng);
        final newPolylines = <Polyline>{};
        if (routePoints.isNotEmpty) {
          newPolylines.add(
            Polyline(
              polylineId: PolylineId('route_${ride.id}'),
              points: routePoints,
              color: AppColors.PRIMARY_COLOR,
              width: 4,
              jointType: JointType.round,
              endCap: Cap.roundCap,
              startCap: Cap.roundCap,
            ),
          );
          debugPrint('Polyline added with ${routePoints.length} points');
        } else {
          debugPrint('No route points returned for ride ${ride.id}');
          _addFallbackPolyline(pickupLatLng, dropoffLatLng);
        }
        // Update polylines reactively
        polylines.assignAll(newPolylines);
      } catch (e) {
        debugPrint('Error generating polyline: $e');
        _addFallbackPolyline(pickupLatLng, dropoffLatLng);
      }
    } else {
      debugPrint('No dropoff location provided for ride ${ride.id}');
    }

    // Update markers reactively
    markers.assignAll(newMarkers);
    update();

    // Store coordinates
    _pickupLatLng = pickupLatLng;
    _dropoffLatLng = dropoffLatLng;

    isLoading.value = false;
    debugPrint(
        'Map data setup complete for ride ${ride.id}, isLoading: ${isLoading.value}');

    // Update map if controller is ready
    if (mapController.value != null && !isLoading.value) {
      _fitBoundsToMarkers();
    }
  }

  // Add fallback polyline
  void _addFallbackPolyline(LatLng pickupLatLng, LatLng dropoffLatLng) {
    polylines.add(
      MapUtils.generatePolyline(
        polylineId: 'route_${ride.id}',
        points: [pickupLatLng, dropoffLatLng],
        color: const Color(0xFFFFA726),
        width: 5,
        geodesic: true,
      ),
    );
    debugPrint('Added fallback straight-line polyline for ride ${ride.id}');
    Get.snackbar('Route Unavailable', 'Showing approximate route',
        snackPosition: SnackPosition.BOTTOM, duration: Duration(seconds: 2));
  }

  // Fit map bounds
  void _fitBoundsToMarkers() {
    if (markers.isEmpty || mapController.value == null) {
      debugPrint('No markers or map controller for ride ${ride.id}');
      return;
    }

    if (_pickupLatLng == null) {
      debugPrint('Pickup coordinates missing for ride ${ride.id}');
      return;
    }

    if (_dropoffLatLng == null || ride.deliveryAddress!.isEmpty) {
      mapController.value!.animateCamera(
        CameraUpdate.newLatLngZoom(_pickupLatLng!, 15),
      );
      debugPrint('Zoomed to pickup for ride ${ride.id}');
      return;
    }

    final coordinates = polylines.isNotEmpty
        ? polylines.first.points
        : [_pickupLatLng!, _dropoffLatLng!];
    final bounds = MapUtils.getBoundsForCoordinates(coordinates);

    mapController.value!.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 80.0),
    );
    debugPrint('Map bounds adjusted for ride ${ride.id}');
  }

  // Geocode address
  Future<LatLng> _geocodeAddress(String address) async {
    try {
      final locations = await geo.locationFromAddress(address);
      if (locations.isNotEmpty) {
        final location = locations.first;
        debugPrint(
            'Geocoded $address to ${location.latitude}, ${location.longitude}');
        return LatLng(location.latitude, location.longitude);
      }
      debugPrint('No coordinates for address: $address');
    } catch (e) {
      debugPrint('Error geocoding address $address: $e');
    }
    return const LatLng(37.42796133580664, -122.085749655962);
  }

  // Getter for initial camera position target
  LatLng get initialLatLng =>
      _pickupLatLng ?? const LatLng(37.42796133580664, -122.085749655962);
}
