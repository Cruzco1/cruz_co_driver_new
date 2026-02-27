import 'dart:async';

import 'package:dropper/utils/helpers/map_utils.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomGoogleMapController extends GetxController {
  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final Rx<Position?> currentPosition = Rx<Position?>(null);
  final Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  StreamSubscription<Position>? _positionStreamSubscription;

  // Initialize with provided markers and polylines
  CustomGoogleMapController({
    Set<Marker>? initialMarkers,
    Set<Polyline>? initialPolylines,
  }) {
    if (initialMarkers != null) {
      markers.addAll(initialMarkers);
    }
    if (initialPolylines != null) {
      polylines.addAll(initialPolylines);
    }
  }

  @override
  void onClose() {
    _positionStreamSubscription?.cancel();
    mapController.value?.dispose();
    mapController.value = null;
    super.onClose();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController.value = controller;
    // _setMapStyle();
  }

  Future<void> getCurrentLocation({
    Function(Position)? onMyLocationButtonPressed,
  }) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar('Error', 'Location services are disabled.');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar('Error', 'Location permission denied.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar('Error', 'Location permission permanently denied.');
        return;
      }

      Position position = await Geolocator.getCurrentPosition();
      currentPosition.value = position;

      if (onMyLocationButtonPressed != null) {
        onMyLocationButtonPressed(position);
      }

      animateToCurrentPosition();
    } catch (e) {
      debugPrint('Error getting current location: $e');
      Get.snackbar('Error', 'Failed to get current location: $e');
    }
  }

  void animateToCurrentPosition() {
    if (currentPosition.value != null && mapController.value != null) {
      mapController.value!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(
              currentPosition.value!.latitude,
              currentPosition.value!.longitude,
            ),
            zoom: 15,
          ),
        ),
      );
    }
  }

  // Future<void> _setMapStyle() async {
  //   if (mapController.value == null) return;
  //
  //   final bool isDarkMode = Get.isDarkMode;
  //   try {
  //     String? mapStyle = await MapUtils.loadMapStyle(isDarkMode);
  //     if (mapStyle != null) {
  //       await mapController.value!.setMapStyle(mapStyle);
  //     }
  //   } catch (e) {
  //     debugPrint('Error setting map style: $e');
  //   }
  // }

  // Force map refresh to ensure polylines/markers are rendered
  Future<void> forceMapRefresh() async {
    if (mapController.value != null) {
      try {
        // Trigger a minimal camera movement to refresh the map
        await mapController.value!.moveCamera(CameraUpdate.zoomBy(0))
          .timeout(const Duration(milliseconds: 500))
          .catchError((e) {
            debugPrint('⚠️ Error during map refresh: $e');
          });
          
        // Add a short delay and try another minimal movement for better reliability
        await Future.delayed(const Duration(milliseconds: 200));
        
        if (mapController.value != null) {
          await mapController.value!.moveCamera(CameraUpdate.scrollBy(0, 0))
            .timeout(const Duration(milliseconds: 500))
            .catchError((e) {
              debugPrint('⚠️ Error during second map refresh: $e');
            });
        }
      } catch (e) {
        debugPrint('⚠️ Exception during map refresh: $e');
      }
    }
  }

  // Update markers reactively and ensure UI updates
  void updateMarkers(Set<Marker> newMarkers) {
    debugPrint("Updating markers: ${newMarkers.length} markers");
    markers.clear();
    markers.addAll(newMarkers);
    markers.refresh(); // Ensure markers are refreshed in UI
    
    // Explicitly update the UI with specific ID
    update(['map_$hashCode']);
    
    // Refresh the map to ensure markers are shown
    forceMapRefresh();
  }

  // Update polylines reactively and ensure UI updates
  void updatePolylines(Set<Polyline> newPolylines) {
    debugPrint("Updating polylines: ${newPolylines.length} polylines");
    polylines.clear();
    polylines.addAll(newPolylines);
    polylines.refresh(); // Ensure polylines are refreshed in UI
    
    // Explicitly update the UI with specific ID
    update(['map_$hashCode']);
    
    // Refresh the map to ensure polylines are shown
    //forceMapRefresh();
  }
}