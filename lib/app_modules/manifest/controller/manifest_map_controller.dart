

import 'package:dropper/app_modules/manifest/model/manifest_model.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/services/directions_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'manifest_controller.dart';

class ManifestMapController extends GetxController {
  // Observable properties
  final RxBool isLoading = true.obs;
  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final Rx<LatLng?> currentLocation = Rx<LatLng?>(null);

  // Custom marker icons
  BitmapDescriptor? pickupIcon;
  BitmapDescriptor? dropoffIcon;
  BitmapDescriptor? currentLocationIcon;

  // Map controller
  GoogleMapController? mapController;

  // Default location (Lahore City Center)
  final LatLng defaultLocation = const LatLng(31.5204, 74.3587);

  // Currently selected item
  Rx<ManifestItem?> selectedItem = Rx<ManifestItem?>(null);

  // Track if icons are loaded
  RxBool iconsLoaded = false.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  //   debugPrint('ManifestMapController initializing - enforcing custom icons');

  //   // Initialize empty sets to prevent null errors
  //   markers.assignAll(<Marker>{});
  //   polylines.assignAll(<Polyline>{});

  //   // Set loading state
  //   isLoading.value = true;

  //   // Preload custom icons
  //   // _loadCustomIcons().then((_) {
  //   //   iconsLoaded.value = true;
  //   //   debugPrint('✅ Custom icons preloaded successfully');

  //   // Continue with location setup
  //   getCurrentLocationOnce().then((success) {
  //     debugPrint('📍 Location setup completed: $success');

  //     isLoading.value = false;
  //     update(['manifest_map']);
  //   });
  //   // });
  // }
@override
void onInit() {
  super.onInit();
  debugPrint('ManifestMapController initializing');

  // Initialize empty sets to prevent null errors
  markers.assignAll(<Marker>{});
  polylines.assignAll(<Polyline>{});

  // Set initial loading state
  isLoading.value = true;

  // Initialize location and icons
  _initializeController();
}
Future<void> _initializeController() async {
  try {
    debugPrint('🔵 Starting controller initialization...');

    // Get current location
    final success = await getCurrentLocationOnce();
    debugPrint('📍 Location setup completed: $success');

    // Load custom icons (optional - can continue without them)
    try {
      await _loadCustomIcons().timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          debugPrint('⚠️ Icon loading timeout - using defaults');
        },
      );
      iconsLoaded.value = true;
      debugPrint('✅ Custom icons loaded');
    } catch (e) {
      debugPrint('⚠️ Error loading icons: $e - using defaults');
      iconsLoaded.value = true; // Set to true to prevent blocking
    }

    // Initialization complete
    isLoading.value = false;
    update(['manifest_map']);
    debugPrint('✅ Controller initialization complete');
  } catch (e, stackTrace) {
    debugPrint('❌ Error initializing controller: $e');
    debugPrint('StackTrace: $stackTrace');
    
    // Ensure loading stops even on error
    isLoading.value = false;
    iconsLoaded.value = true;
    update(['manifest_map']);
  }
}

// Improved onMapCreated
void onMapCreated(GoogleMapController controller) async {
  debugPrint('🗺️ Map created');
  
  if (_isDisposed) {
    debugPrint('⚠️ Controller is already disposed, not setting map controller');
    return;
  }
  
  mapController = controller;

  // Wait for map to be ready
  await Future.delayed(const Duration(milliseconds: 300));
  
  if (_isDisposed) {
    debugPrint('⚠️ Controller disposed during initialization delay');
    return;
  }

  // Add current location marker if available
  if (currentLocation.value != null) {
    await _addCurrentLocationMarker();
  }

  // Create markers if manifest items exist
  final manifestController = Get.find<ManifestController>();
  if (manifestController.manifestItems.isNotEmpty) {
  //  await createMarkersFromManifestItems(manifestController.manifestItems);
  }

  debugPrint('✅ Map initialized with ${markers.length} markers');
  
  isLoading.value = false;
  update(['manifest_map']);
}
  // Flag to track if controller is disposed
  bool _isDisposed = false;

  @override
  void onClose() {
    debugPrint('🔄 Cleaning up ManifestMapController resources');
    _isDisposed = true;
    isLoading.value = false;
    markers.clear();
    polylines.clear();

    try {
      if (mapController != null) {
        mapController!.dispose();
        debugPrint('✅ Map controller disposed successfully');
      }
    } catch (e) {
      debugPrint('⚠️ Error disposing map controller: $e');
    }
    mapController = null;
    super.onClose();
  }

  // Initialize map controller
  // void onMapCreated(GoogleMapController controller) async {
  //   debugPrint('🗺️ Map created');
  //   if (_isDisposed) {
  //     debugPrint(
  //         '⚠️ Controller is already disposed, not setting map controller');
  //     return;
  //   }
  //   mapController = controller;

  //   // Wait for map initialization
  //   Future.delayed(const Duration(milliseconds: 300), () {
  //     if (_isDisposed) {
  //       debugPrint('⚠️ Controller disposed during initialization delay');
  //       return;
  //     }

  //     // Add current location marker
  //     if (currentLocation.value != null) {
  //       _addCurrentLocationMarker();
  //     }

  //     if (Get.find<ManifestController>().manifestItems.isNotEmpty) {
  //        createMarkersFromManifestItems(Get.find<ManifestController>().manifestItems);
  //     }

  //     if (markers.isEmpty && iconsLoaded.value) {
  //       debugPrint('🔄 Map initialized but no markers - refreshing markers');
  //       _safeMapRefresh();
  //     } else {
  //       debugPrint('✅ Map initialized with ${markers.length} existing markers');
  //     }

  //     isLoading.value = false;
  //     update(['manifest_map']);
  //   });
  // }

  // Add current location marker with custom icon
  Future<void> _addCurrentLocationMarker() async {
    if (currentLocation.value == null) return;

    if (!iconsLoaded.value) {
      await _loadCustomIcons();
      iconsLoaded.value = true;
    }

    final BitmapDescriptor icon = currentLocationIcon ??
        BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);

    markers.add(
      Marker(
        markerId: const MarkerId('current_location'),
        position: currentLocation.value!,
        icon: icon,
        infoWindow: const InfoWindow(
          title: 'Current Location',
          snippet: 'You are here',
        ),
        zIndexInt: 2,
      ),
    );

    markers.refresh();
    // List<ManifestItem> items = [];
    // createMarkersFromManifestItems(items);
    update(['manifest_map']);
    debugPrint('✅ Current location marker added');
  }

  // Get current location once at initialization
  Future<bool> getCurrentLocationOnce() async {
    try {
      if (currentLocation.value != null) {
        return true;
      }

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint('Location services are disabled');
        return false;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint('Location permissions are denied');
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint('Location permissions are permanently denied');
        return false;
      }

      Position position = await Geolocator.getCurrentPosition();
      currentLocation.value = LatLng(position.latitude, position.longitude);
      return true;
    } catch (e) {
      debugPrint('Error getting location: $e');
      return false;
    }
  }

  // Create markers for all manifest items
  // Future<void> createMarkersFromManifestItems(List<ManifestItem> items) async {
  //   isLoading.value = true;
  //   debugPrint('🔵 Creating markers from ${items.length} manifest items');
  //
  //   // Ensure icons are loaded
  //   if (!iconsLoaded.value) {
  //     debugPrint('⚠️ Icons not loaded yet, loading now...');
  //     await _loadCustomIcons();
  //     iconsLoaded.value = true;
  //   }
  //
  //   final Set<Marker> newMarkers = <Marker>{};
  //
  //   // Add current location marker
  //   if (currentLocation.value != null) {
  //     final BitmapDescriptor icon = currentLocationIcon ??
  //         BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
  //     debugPrint('📍 Adding current location marker with custom icon');
  //     newMarkers.add(
  //       Marker(
  //         markerId: const MarkerId('current_location'),
  //         position: currentLocation.value!,
  //         icon: icon,
  //         infoWindow: const InfoWindow(title: 'Current Location'),
  //       ),
  //     );
  //   }
  //
  //   // Add markers for all manifest items with valid locations
  //   for (final item in items) {
  //     if (item.data?.dLat != null && item.data?.dLng != null) {
  //       final location = LatLng(item.data!.dLat!, item.data!.dLng!);
  //       BitmapDescriptor icon;
  //
  //       if (item.data!.orderType == 'delivery' &&
  //           item.data!.restaurant?.logo != null) {
  //         final Uint8List restMarker =
  //             await HelperFunctions().getCircularMarkerWithNestedImage(
  //           nestedImagePath:
  //               ApiConstant.imageBaseUrl + item.data!.restaurant!.logo!,
  //           isNetworkImage: false,
  //           markerSize: 64.0,
  //           backgroundColor: Colors.white,
  //           borderColor: AppColors.PRIMARY_COLOR,
  //           borderWidth: 2.0,
  //           padding: 4.0,
  //         );
  //         try {
  //           debugPrint(
  //               '🔄 Loading restaurant logo for item ${item.data!.id}: ${ApiConstant.imageBaseUrl + item.data!.restaurant!.logo!}');
  //           icon = await _createBitmapDescriptorFromUrl(
  //               ApiConstant.imageBaseUrl + item.data!.restaurant!.logo!);
  //         } catch (e) {
  //           debugPrint(
  //               '⚠️ Failed to load restaurant logo for item ${item.data!.id}: $e');
  //           if (item.data!.restaurant?.logo != null) {
  //             icon = await _createBitmapDescriptorFromUrl(
  //                 ApiConstant.imageBaseUrl + item.data!.restaurant!.logo!);
  //           } else {
  //             icon = BitmapDescriptor.defaultMarkerWithHue(
  //                 BitmapDescriptor.hueRed);
  //           }
  //         }
  //       } else {
  //         if (item.data!.orderType == 'delivery' &&
  //             item.data!.restaurant?.logo != null) {
  //           try {
  //             icon = await _createBitmapDescriptorFromUrl(
  //                 ApiConstant.imageBaseUrl + item.data!.restaurant!.logo!);
  //           } catch (e) {
  //             debugPrint('Error loading custom icon: $e');
  //             icon = BitmapDescriptor.defaultMarkerWithHue(
  //                 BitmapDescriptor.hueRed);
  //           }
  //         } else {
  //           icon = pickupIcon ??
  //               BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
  //         }
  //         debugPrint(
  //             '🔵 Using ${item.data!.orderType == 'delivery' ? 'dropoff' : 'pickup'} icon for item ${item.data!.id}');
  //       }
  //
  //       newMarkers.add(
  //         Marker(
  //           markerId: MarkerId('manifest_${item.data!.id}'),
  //           position: location,
  //           icon: icon,
  //           infoWindow: InfoWindow(
  //             title: item.data!.restaurant?.userName ?? 'Unknown',
  //             snippet: item.data!.deliveryAddress ?? 'Unknown',
  //           ),
  //           onTap: () {
  //             selectedItem.value = item;
  //             showLocationOnMap(item, generateRoutes: false);
  //           },
  //         ),
  //       );
  //     } else {
  //       debugPrint('⚠️ Skipping item ${item.data?.id} due to missing lat/lng');
  //     }
  //   }
  //
  //   debugPrint('✅ Adding ${newMarkers.length} markers to map');
  //   markers.assignAll(newMarkers);
  //   update(['manifest_map']);
  //
  //   // Refresh map to ensure markers are displayed
  //   if (mapController != null) {
  //     try {
  //       debugPrint('🔄 Triggering map refresh');
  //       await _safeMapRefresh();
  //     } catch (e) {
  //       debugPrint('⚠️ Map controller not ready for camera update: $e');
  //     }
  //   }
  //
  //   isLoading.value = false;
  //   debugPrint('✅ Markers created successfully');
  // }

  // Future<void> createMarkersFromManifestItems(List<ManifestItem> items) async {
  //   try {
  //     isLoading.value = true;
  //     debugPrint('🔵 Creating markers from ${items.length} manifest items');
  //
  //     // Ensure icons are loaded
  //     // if (!iconsLoaded.value) {
  //     //   debugPrint('⚠️ Icons not loaded yet, loading now...');
  //     //   await _loadCustomIcons().timeout(
  //     //     const Duration(seconds: 5),
  //     //     onTimeout: () {
  //     //       debugPrint('⚠️ Timeout loading custom icons, using defaults');
  //     //       iconsLoaded.value = true; // Prevent infinite loading
  //     //     },
  //     //   );
  //     // }
  //
  //     final Set<Marker> newMarkers = <Marker>{};
  //
  //     // Add current location marker
  //     if (currentLocation.value != null) {
  //       final BitmapDescriptor icon = currentLocationIcon ??
  //           BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
  //       debugPrint('📍 Adding current location marker with custom icon');
  //       newMarkers.add(
  //         Marker(
  //           markerId: const MarkerId('current_location'),
  //           position: currentLocation.value!,
  //           icon: icon,
  //           infoWindow: const InfoWindow(title: 'Current Location'),
  //         ),
  //       );
  //     } else {
  //       debugPrint('⚠️ Current location not available');
  //     }
  //
  //     // Add markers for all manifest items with valid locations
  //     for (final item in items) {
  //       if (item.data == null ||
  //           item.data!.dLat == null ||
  //           item.data!.dLng == null) {
  //         debugPrint(
  //             '⚠️ Skipping item ${item.data?.id ?? 'unknown'} due to missing data or lat/lng');
  //         continue;
  //       }
  //
  //       final double? latitude = item.data!.restaurant!.latitude;
  //       final double? longitude = item.data!.restaurant!.longitude;
  //
  //       final location = LatLng(latitude!, longitude!);
  //       debugPrint('restaurant location for item ${item.data!.id}: $location');
  //
  //       BitmapDescriptor icon;
  //
  //       if (item.data!.orderType == 'delivery') {
  //         // icon = dropoffIcon ??
  //         //     BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
  //
  //         // Try to use restaurant logo if available
  //         if (item.data!.restaurant?.logo != null) {
  //           final logoUrl =
  //               ApiConstant.imageBaseUrl + item.data!.restaurant!.logo!;
  //           try {
  //             debugPrint(
  //                 '🔄 Creating custom circular marker for item ${item.data!.id} with logo: $logoUrl');
  //             final Uint8List restMarker = await HelperFunctions()
  //                 .getCircularMarkerWithNestedImage(
  //                   nestedImagePath: logoUrl,
  //                   isNetworkImage: true,
  //                   markerSize: 64.0,
  //                   backgroundColor: Colors.white,
  //                   borderColor: AppColors.PRIMARY_COLOR,
  //                   borderWidth: 2.0,
  //                   padding: 4.0,
  //                 )
  //                 .timeout(const Duration(seconds: 10));
  //             icon = BitmapDescriptor.fromBytes(restMarker);
  //             debugPrint(
  //                 '✅ Using custom circular marker with restaurant logo for item ${item.data!.id}');
  //           } catch (e) {
  //             debugPrint(
  //                 '⚠️ Failed to create custom circular marker for item ${item.data!.id}: $e');
  //             try {
  //               // Fallback to default restaurant icon
  //               debugPrint(
  //                   '🔄 Trying default restaurant icon: ${AppImages.restIcon}');
  //               final Uint8List restMarker = await HelperFunctions()
  //                   .getCircularMarkerWithNestedImage(
  //                     nestedImagePath: AppImages.restIcon,
  //                     isNetworkImage: false,
  //                     markerSize: 64.0,
  //                     backgroundColor: Colors.white,
  //                     borderColor: AppColors.PRIMARY_COLOR,
  //                     borderWidth: 2.0,
  //                     padding: 4.0,
  //                   )
  //                   .timeout(const Duration(seconds: 3));
  //               icon = BitmapDescriptor.fromBytes(restMarker);
  //               debugPrint(
  //                   '🔵 Using default restaurant icon for item ${item.data!.id}');
  //             } catch (e) {
  //               debugPrint('⚠️ Failed to load default restaurant icon: $e');
  //               icon = dropoffIcon ??
  //                   BitmapDescriptor.defaultMarkerWithHue(
  //                       BitmapDescriptor.hueRed);
  //               debugPrint(
  //                   '🔵 Fallback to dropoff icon for item ${item.data!.id}');
  //             }
  //           }
  //         } else {
  //           debugPrint(
  //               '🔄 No restaurant logo, using default restaurant icon: ${AppImages.restIcon}');
  //           try {
  //             final Uint8List restMarker = await HelperFunctions()
  //                 .getCircularMarkerWithNestedImage(
  //                   nestedImagePath: AppImages.restIcon,
  //                   isNetworkImage: false,
  //                   markerSize: 64.0,
  //                   backgroundColor: Colors.white,
  //                   borderColor: AppColors.PRIMARY_COLOR,
  //                   borderWidth: 2.0,
  //                   padding: 4.0,
  //                 )
  //                 .timeout(const Duration(seconds: 3));
  //             icon = BitmapDescriptor.fromBytes(restMarker);
  //             debugPrint(
  //                 '🔵 Using default restaurant icon for item ${item.data!.id}');
  //           } catch (e) {
  //             debugPrint('⚠️ Failed to load default restaurant icon: $e');
  //             icon = dropoffIcon ??
  //                 BitmapDescriptor.defaultMarkerWithHue(
  //                     BitmapDescriptor.hueRed);
  //             debugPrint(
  //                 '🔵 Fallback to dropoff icon for item ${item.data!.id}');
  //           }
  //         }
  //       } else {
  //         icon = pickupIcon ??
  //             BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
  //         debugPrint('🔵 Using pickup icon for item ${item.data!.id}');
  //       }
  //
  //       newMarkers.add(
  //         Marker(
  //           markerId: MarkerId('manifest_${item.data!.restaurant!.id}'),
  //           position: location,
  //           icon: icon,
  //           infoWindow: InfoWindow(
  //             title: item.data!.restaurant?.userName ?? 'Unknown',
  //             snippet: item.data!.restaurant!.address ?? 'Unknown',
  //           ),
  //           onTap: () {
  //             selectedItem.value = item;
  //             showLocationOnMap(item, generateRoutes: false);
  //           },
  //         ),
  //       );
  //     }
  //
  //     debugPrint('✅ Adding ${newMarkers.length} markers to map');
  //     markers.assignAll(newMarkers);
  //     markers.refresh(); // Ensure RxSet notifies listeners
  //     update(['manifest_map']);
  //
  //     // Refresh map to ensure markers are displayed
  //     if (mapController != null) {
  //       try {
  //         debugPrint('🔄 Triggering map refresh');
  //         await _safeMapRefresh();
  //       } catch (e) {
  //         debugPrint('⚠️ Map controller not ready for camera update: $e');
  //       }
  //     } else {
  //       debugPrint('⚠️ Map controller is null, cannot refresh map');
  //     }
  //
  //     isLoading.value = false;
  //     debugPrint('✅ Markers created successfully');
  //   } catch (e, stackTrace) {
  //     debugPrint('❌ Error in createMarkersFromManifestItems: $e');
  //     debugPrint('Stack trace: $stackTrace');
  //     isLoading.value = false;
  //   }
  // }

  Future<void> createMarkersFromManifestItems(List<ManifestItem> items) async {
    try {
      isLoading.value = true;
      debugPrint(
          '🔵 Creating markers and polylines from ${items.length} manifest items');
      final Uint8List dropoffCompositeBytes =
          await HelperFunctions().getCircularMarkerWithNestedImage(
        nestedImagePath: AppImages.homePng,
        isNetworkImage: false,
        markerSize: 80,
        backgroundColor: Colors.white,
        borderColor: AppColors.PRIMARY_COLOR,
        borderWidth: 3.0,
        padding: 10.0,
      );
      dropoffIcon = BitmapDescriptor.fromBytes(dropoffCompositeBytes);
      // // Ensure icons are loaded
      // if (!iconsLoaded.value) {
      //   debugPrint('⚠️ Icons not loaded yet, loading now...');
      //   await _loadCustomIcons().timeout(
      //     const Duration(seconds: 5),
      //     onTimeout: () {
      //       debugPrint('⚠️ Timeout loading custom icons, using defaults');
      //       iconsLoaded.value = true; // Prevent infinite loading
      //     },
      //   );
      // }

      final Set<Marker> newMarkers = <Marker>{};
      final Set<Polyline> newPolylines = <Polyline>{};

      // Add current location marker
      if (currentLocation.value != null) {
        final BitmapDescriptor icon = currentLocationIcon ??
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
        debugPrint('📍 Adding current location marker with custom icon');
        newMarkers.add(
          Marker(
            markerId: const MarkerId('current_location'),
            position: currentLocation.value!,
            icon: icon,
            infoWindow: const InfoWindow(title: 'Current Location'),
          ),
        );
      } else {
        debugPrint('⚠️ Current location not available');
      }

      // Add markers and polylines for all manifest items
      for (final item in items) {
        // Validate item data
        if (item.data == null) {
          debugPrint(
              '⚠️ Skipping item ${item.data?.id ?? 'unknown'} due to missing data');
          continue;
        }

        // Validate delivery location (dLat, dLng)
        final double? deliveryLat = double.tryParse(item.data!.deliveryLat.toString());
        final double? deliveryLng =  double.tryParse(item.data!.deliveryLat.toString());
        final bool hasValidDeliveryLocation = deliveryLat != null &&
            deliveryLng != null &&
            !deliveryLat.isNaN &&
            !deliveryLng.isNaN &&
            deliveryLat >= -90 &&
            deliveryLat <= 90 &&
            deliveryLng >= -180 &&
            deliveryLng <= 180;

        // Validate restaurant location (restaurant.latitude, restaurant.longitude)
        // final bool hasValidRestaurant = item.data!.restaurant != null;
        final double? restaurantLat = double.tryParse(item.data!.pickupLat.toString());
        final double? restaurantLng = double.tryParse(item.data!.pickupLong.toString());
        final bool hasValidRestaurantLocation = restaurantLat != null &&
            restaurantLng != null &&
            !restaurantLat.isNaN &&
            !restaurantLng.isNaN &&
            restaurantLat >= -90 &&
            restaurantLat <= 90 &&
            restaurantLng >= -180 &&
            restaurantLng <= 180;

        if (!hasValidDeliveryLocation && !hasValidRestaurantLocation) {
          debugPrint(
              '⚠️ Skipping item ${item.data!.id} due to invalid delivery and restaurant locations');
          debugPrint(
              'Delivery: lat=$deliveryLat, lng=$deliveryLng; Restaurant: lat=$restaurantLat, lng=$restaurantLng');
          continue;
        }

        // Create restaurant marker (if valid)
        if (hasValidRestaurantLocation) {
          final location = LatLng(restaurantLat, restaurantLng);
          debugPrint(
              '📍 Adding restaurant marker for item ${item.data!.id} at location: $location');

          BitmapDescriptor icon;

          // Try to create icon with restaurant logo from logo field
          if (item.data!.vehicle?.logo != null &&
              item.data!.vehicle!.logo!.isNotEmpty) {
            // Use logo as logoUrl
            final logoUrl = item.data!.vehicle!.logo!;
            debugPrint('🔄 Creating restaurant marker with logo: $logoUrl');

            try {
              // Check if address contains a valid URL for the logo
              bool isValidUrl = Uri.tryParse(logoUrl)?.isAbsolute == true;
              if (!isValidUrl && !logoUrl.startsWith('http')) {
                // If address doesn't contain full URL, construct it with base URL
                final fullLogoUrl = ApiConstant.imageBaseUrl + logoUrl;
                debugPrint('🔄 Constructing full URL: $fullLogoUrl');

                final Uint8List restMarker = await HelperFunctions()
                    .getCircularMarkerWithNestedImage(
                      nestedImagePath: fullLogoUrl,
                      isNetworkImage: true,
                      markerSize: 80.0,
                      backgroundColor: Colors.white,
                      borderColor: AppColors.PRIMARY_COLOR,
                      borderWidth: 3.0,
                      padding: 10.0,
                    )
                    .timeout(const Duration(seconds: 15));
                icon = BitmapDescriptor.fromBytes(restMarker);
                debugPrint(
                    '✅ Successfully created restaurant marker with address logo for item ${item.data!.id}');
              } else {
                // Address contains full URL
                final Uint8List restMarker = await HelperFunctions()
                    .getCircularMarkerWithNestedImage(
                      nestedImagePath: logoUrl,
                      isNetworkImage: true,
                      markerSize: 80.0,
                      backgroundColor: Colors.white,
                      borderColor: AppColors.PRIMARY_COLOR,
                      borderWidth: 3.0,
                      padding: 10.0,
                    )
                    .timeout(const Duration(seconds: 15));
                icon = BitmapDescriptor.fromBytes(restMarker);
                debugPrint(
                    '✅ Successfully created restaurant marker with direct address URL for item ${item.data!.id}');
              }
            } catch (e) {
              debugPrint(
                  '⚠️ Failed to load restaurant logo from address for item ${item.data!.id}: $e');

              // Fallback to default restaurant icon
              try {
                debugPrint(
                    '🔄 Trying default restaurant icon: ${AppImages.restIcon}');
                final Uint8List restMarker =
                    await HelperFunctions().getCircularMarkerWithNestedImage(
                  nestedImagePath: AppImages.restIcon,
                  isNetworkImage: false,
                  markerSize: 80.0,
                  backgroundColor: Colors.white,
                  borderColor: AppColors.PRIMARY_COLOR,
                  borderWidth: 3.0,
                  padding: 10.0,
                );
                icon = BitmapDescriptor.fromBytes(restMarker);
                debugPrint(
                    '🔵 Using default restaurant icon for item ${item.data!.id}');
              } catch (e) {
                debugPrint('⚠️ Failed to load default restaurant icon: $e');
                icon = BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueBlue);
              }
            }
          } else {
            // No address available, use default restaurant icon
            debugPrint(
                '🔄 No address available for item ${item.data!.id}, using default restaurant icon');
            try {
              final Uint8List restMarker =
                  await HelperFunctions().getCircularMarkerWithNestedImage(
                nestedImagePath: AppImages.restIcon,
                isNetworkImage: false,
                markerSize: 80.0,
                backgroundColor: Colors.white,
                borderColor: AppColors.PRIMARY_COLOR,
                borderWidth: 3.0,
                padding: 10.0,
              );
              icon = BitmapDescriptor.fromBytes(restMarker);
              debugPrint(
                  '🔵 Using default restaurant icon for item ${item.data!.id} (no address)');
            } catch (e) {
              debugPrint('⚠️ Failed to load default restaurant icon: $e');
              icon = BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueBlue);
            }
          }

          newMarkers.add(
            Marker(
              markerId: MarkerId('restaurant_${item.data!.id}'),
              position: location,
              icon: icon,
              // infoWindow: InfoWindow(
              //   title: item.data!.restaurant?.userName ?? 'Unknown Restaurant',
              //   snippet: item.data!.restaurant?.address ?? 'Unknown Address',
              // ),
              zIndex: 2,
              onTap: () {
                selectedItem.value = item;
                showLocationOnMap(item, generateRoutes: false);
              },
            ),
          );
          debugPrint('✅ Restaurant marker added for item ${item.data!.id}');
        }

        // Create delivery marker (if valid)
        if (hasValidDeliveryLocation) {
          final location = LatLng(deliveryLat, deliveryLng);
          debugPrint(
              '📍 Adding delivery marker for item ${item.data!.id} at location: $location');

          final BitmapDescriptor icon = dropoffIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);

          newMarkers.add(
            Marker(
              markerId: MarkerId('delivery_${item.data!.id}'),
              position: location,
              icon: icon,
              infoWindow: InfoWindow(
                title:
                    'Delivery: ${item.data!.vehicle?.name ?? 'Unknown'}',
                snippet:
                    item.data!.deliveryAddress ?? 'Unknown Delivery Address',
              ),
              onTap: () {
                selectedItem.value = item;
                showLocationOnMap(item, generateRoutes: false);
              },
            ),
          );
          debugPrint(
              '✅ Delivery marker added for item ${item.data!.id} at $location');
        }

        // Create polyline between restaurant and delivery locations (if both valid)
        if (hasValidRestaurantLocation && hasValidDeliveryLocation) {
          final restaurantLocation = LatLng(restaurantLat, restaurantLng);
          final deliveryLocation = LatLng(deliveryLat, deliveryLng);
          debugPrint(
              '🛤️ Creating polyline for item ${item.data!.id} from $restaurantLocation to $deliveryLocation');
          newPolylines.add(
            Polyline(
              polylineId: PolylineId('route_${item.data!.id}'),
              points: [restaurantLocation, deliveryLocation],
              color: Colors.blue,
              width: 5,
              patterns: [PatternItem.dash(10), PatternItem.gap(10)],
              consumeTapEvents: true,
              onTap: () {
                debugPrint('🛤️ Polyline tapped for item ${item.data!.id}');
                selectedItem.value = item;
                showLocationOnMap(item, generateRoutes: false);
              },
            ),
          );
          debugPrint('✅ Polyline added for item ${item.data!.id}');
        } else {
          debugPrint(
              '⚠️ Cannot create polyline for item ${item.data!.id}: missing valid locations');
        }
      }

      debugPrint(
          '✅ Adding ${newMarkers.length} markers and ${newPolylines.length} polylines to map');
      markers.assignAll(newMarkers);
      polylines.assignAll(newPolylines); // Ensure polylines is RxSet<Polyline>
      markers.refresh();
      polylines.refresh();
      update(['manifest_map']);

      // Refresh map to ensure markers and polylines are displayed
      if (mapController != null) {
        try {
          debugPrint('🔄 Triggering map refresh');
          await _safeMapRefresh();
        } catch (e) {
          debugPrint('⚠️ Map controller not ready for camera update: $e');
        }
      } else {
        debugPrint('⚠️ Map controller is null, cannot refresh map');
      }

      isLoading.value = false;
      debugPrint('✅ Markers and polylines created successfully');
    } catch (e, stackTrace) {
      debugPrint('❌ Error in createMarkersFromManifestItems: $e');
      debugPrint('Stack trace: $stackTrace');
      isLoading.value = false;
    }
  }

  // Show location on map
  void showLocationOnMap(ManifestItem item, {bool generateRoutes = false}) {
    if (item.data?.deliveryLat == null || item.data?.deliveryLong == null) {
      debugPrint('Item has no valid location');
      return;
    }
    final double? lat = double.tryParse(item.data!.deliveryLat!);
    final double? lng = double.tryParse(item.data!.deliveryLong!);
    final location = LatLng(lat!, lng!);

    if (!_isDisposed && mapController != null) {
      try {
        mapController
            ?.animateCamera(CameraUpdate.newLatLngZoom(location, 15))
            .timeout(const Duration(seconds: 2))
            .catchError((e) {
          debugPrint('⚠️ Error animating camera to item location: $e');
        });
      } catch (e) {
        debugPrint('⚠️ Exception during camera animation to item: $e');
      }
    }

    selectedItem.value = item;

    if (generateRoutes && currentLocation.value != null) {
      generateRoadFollowingRoute(currentLocation.value!, location);
    }

    update(['manifest_map']);
  }

  // Generate route that follows roads
  Future<void> generateRoadFollowingRoute(
      LatLng origin, LatLng destination) async {
    isLoading.value = true;

    try {
      polylines.clear();
      final routePoints =
          await DirectionsService.getRouteCoordinatesFromDirectionsApi(
              origin, destination);

      if (routePoints.isEmpty) {
        debugPrint('Could not get route - falling back to direct line');
        polylines.add(
          Polyline(
            polylineId: const PolylineId('direct_route'),
            points: [origin, destination],
            color: AppColors.PRIMARY_COLOR,
            width: 5,
          ),
        );
      } else {
        polylines.add(
          Polyline(
            polylineId: const PolylineId('road_route'),
            points: routePoints,
            color: AppColors.PRIMARY_COLOR.withAlpha(100),
            width: 5,
            jointType: JointType.round,
            endCap: Cap.roundCap,
            startCap: Cap.roundCap,
          ),
        );

        if (!_isDisposed && mapController != null) {
          try {
            final LatLngBounds bounds = boundsFromLatLngList(routePoints);
            mapController
                ?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 80.0))
                .timeout(const Duration(seconds: 2))
                .catchError((e) {
              debugPrint('⚠️ Error animating camera to show route: $e');
            });
          } catch (e) {
            debugPrint('⚠️ Exception preparing camera animation: $e');
          }
        }
      }

      update(['manifest_map']);
    } catch (e) {
      debugPrint('Error generating route: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Generate road-following routes for all manifest items
  Future<void> generateRoutesForAllManifestItems(
      List<ManifestItem> items) async {
    debugPrint('🔵 Generating routes for ${items.length} items');

    if (items.isEmpty || currentLocation.value == null) {
      debugPrint('🔴 Cannot generate routes - missing location data');
      return;
    }

    isLoading.value = true;
    polylines.clear();

    final Set<Polyline> newPolylines = <Polyline>{};
    final List<LatLng> allPoints = [currentLocation.value!];

    final validItems = items
        .where((item) => item.data?.deliveryLat != null && item.data?.deliveryLong != null)
        .toList();

    if (validItems.isEmpty) {
      isLoading.value = false;
      return;
    }

    debugPrint(
        '🔄 Generating routes in order: ${validItems.map((e) => e.data!.id).join(', ')}');

    for (int i = 0; i < validItems.length; i++) {

      final item = validItems[i];
      final double? lat = double.tryParse(item.data!.deliveryLat!);
      final double? lng = double.tryParse(item.data!.deliveryLong!);
      final destination = LatLng(lat!, lng!);
      allPoints.add(destination);

      // final icon = (item.data!.orderType == 'delivery')
      //     ? (dropoffIcon ??
      //         BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed))
      //     : (pickupIcon ??
      //         BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue));

      // markers.add(
      //   Marker(
      //     markerId: MarkerId('manifest_${item.data!.id}'),
      //     position: destination,
      //     icon: icon,
      //     infoWindow: InfoWindow(
      //       title: item.data!.restaurant?.userName ?? 'Unknown',
      //       snippet: item.data!.deliveryAddress ?? 'Unknown',
      //     ),
      //     onTap: () {
      //       selectedItem.value = item;
      //       showLocationOnMap(item, generateRoutes: false);
      //     },
      //   ),
      // );

      try {
        final routePoints =
            await DirectionsService.getRouteCoordinatesFromDirectionsApi(
                currentLocation.value!, destination);

        if (routePoints.isNotEmpty) {
          final isTopItem = i == 0;
          final polylineColor = isTopItem
              ? AppColors.PRIMARY_COLOR
              : (item.data! == 'delivery'
                  ? AppColors.PRIMARY_COLOR.withAlpha(150)
                  : AppColors.PRIMARY_COLOR.withAlpha(150));
          final polylineWidth = isTopItem ? 6 : 3;

          newPolylines.add(
            Polyline(
              polylineId: PolylineId('route_${item.data!.id}'),
              points: routePoints,
              color: polylineColor,
              width: polylineWidth,
              zIndex: isTopItem ? 2 : 1,
              geodesic: true,
              visible: true,
            ),
          );
        } else {
          debugPrint(
              '⚠️ No route returned from Directions API for item ${item.data!.id}');
        }
      } catch (e) {
        debugPrint('❌ Error generating route for item ${item.data!.id}: $e');
      }
    }

    debugPrint('✅ Adding ${newPolylines.length} polylines to map');
    polylines.assignAll(newPolylines);
    update(['manifest_map']);

    if (!_isDisposed && mapController != null && allPoints.length > 1) {
      try {
        final bounds = boundsFromLatLngList(allPoints);
        await mapController!
            .animateCamera(CameraUpdate.newLatLngBounds(bounds, 80.0))
            .timeout(const Duration(seconds: 2));
      } catch (e) {
        debugPrint('⚠️ Error animating camera to bounds: $e');
      }
    }

    isLoading.value = false;
  }

  // Full regeneration of map data with current item order
  Future<void> regenerateMapWithCurrentOrder(List<ManifestItem> items) async {
    debugPrint(
        '🔄 Complete regeneration of map with ${items.length} items in current order');

    isLoading.value = true;
    update(['manifest_map']);

    markers.clear();
    polylines.clear();

  //  await createMarkersFromManifestItems(items);

    final bool locationSuccess = await getCurrentLocationOnce();
    if (!locationSuccess || currentLocation.value == null) {
      debugPrint('⚠️ Failed to get current location for route generation');
      isLoading.value = false;
      update(['manifest_map']);
      return;
    }

    final Set<Polyline> newPolylines = {};
    final List<LatLng> allPoints = [currentLocation.value!];

    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      if (item.data?.deliveryLat == null || item.data?.deliveryLong == null) continue;
      final double? lat = double.tryParse(item.data!.deliveryLat!);
      final double? lng = double.tryParse(item.data!.deliveryLong!);
      final destination = LatLng(lat!, lng!);
      allPoints.add(destination);

      try {
        final routePoints =
            await DirectionsService.getRouteCoordinatesFromDirectionsApi(
                currentLocation.value!, destination);

        final bool isTopPriority = i == 0;
        final Color polylineColor = isTopPriority
            ? AppColors.PRIMARY_COLOR
            : (item.data! == 'delivery'
                ? AppColors.PRIMARY_COLOR.withAlpha(140)
                : AppColors.PRIMARY_COLOR.withAlpha(140));
        final int polylineWidth = isTopPriority ? 4 : 3;
        final int zIndex = isTopPriority ? 10 : 1;

        debugPrint(
            '${isTopPriority ? "🟢" : "🔵"} Creating polyline for item ${item.data!.id} '
            '(${isTopPriority ? "TOP PRIORITY" : "regular"}): '
            'width=$polylineWidth, zIndex=$zIndex');

        final polyline = Polyline(
          polylineId: PolylineId('route_${item.data!.id}'),
          points: routePoints.isNotEmpty
              ? routePoints
              : [currentLocation.value!, destination],
          color: polylineColor,
          width: polylineWidth,
          jointType: JointType.round,
          endCap: Cap.roundCap,
          startCap: Cap.roundCap,
          geodesic: true,
          zIndex: zIndex,
          visible: true,
        );

        newPolylines.add(polyline);
      } catch (e) {
        debugPrint('⚠️ Error generating route for item ${item.data!.id}: $e');
      }
    }

    debugPrint('🔵 Setting ${newPolylines.length} new polylines');
    polylines.assignAll(newPolylines);

    if (mapController != null && allPoints.length > 1) {
      final LatLngBounds bounds = boundsFromLatLngList(allPoints);
      mapController!.animateCamera(CameraUpdate.newLatLngBounds(bounds, 80.0));
    }

    isLoading.value = false;
    update(['manifest_map']);

    if (mapController != null) {
      Future.delayed(const Duration(milliseconds: 100), () {
        mapController!.moveCamera(CameraUpdate.scrollBy(1, 0)).then((_) {
          mapController!.moveCamera(CameraUpdate.scrollBy(-1, 0));
        });
      });
    }
  }


  // Generate bounds from a list of LatLng points
  LatLngBounds boundsFromLatLngList(List<LatLng> points) {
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

  // Clear selected route
  void clearSelectedRoute() {
    selectedItem.value = null;
    polylines.clear();
    update(['manifest_map']);
  }

  // Simple Haversine distance calculation
  // Update polyline styles based on job priority
  void updatePolylineStyles() {
    if (polylines.isEmpty) {
      debugPrint('⚠️ Cannot update polyline styles - polylines set is empty');
      return;
    }

    debugPrint('🔄 Updating styles for ${polylines.length} polylines');
    final Set<Polyline> updatedPolylines = <Polyline>{};
    int index = 0;

    for (var polyline in polylines) {
      final isTopPriority = index == 0;
      final color = isTopPriority
          ? AppColors.PRIMARY_COLOR
          : (polyline.polylineId.value.contains('delivery')
              ? AppColors.PRIMARY_COLOR.withAlpha(150)
              : AppColors.PRIMARY_COLOR.withAlpha(150));
      final width = isTopPriority ? 4 : 3;

      debugPrint(
          '🔄 Polyline ${index + 1}: ${polyline.polylineId.value}, isTopPriority: $isTopPriority, '
          'width: $width, color: ${color.toString()}');

      updatedPolylines.add(
        Polyline(
          polylineId: polyline.polylineId,
          points: polyline.points,
          color: color,
          width: width,
          jointType: JointType.round,
          endCap: Cap.roundCap,
          startCap: Cap.roundCap,
          geodesic: true,
          visible: true,
        ),
      );
      index++;
    }

    polylines.clear();
    polylines.addAll(updatedPolylines);
    update(['manifest_map']);

    if (mapController != null) {
      debugPrint('📍 Forcing map redraw');
      mapController!.moveCamera(CameraUpdate.scrollBy(1, 0)).then((_) {
        mapController!.moveCamera(CameraUpdate.scrollBy(-1, 0));
      });
    }
  }

  // Re-prioritize polylines
  void reprioritizePolylines() {
    if (polylines.isEmpty) return;

    debugPrint('🔄 Re-prioritizing polylines to ensure visibility order');
    final Set<Polyline> currentPolylines = polylines.toSet();
    polylines.clear();

    final nonPrimaryPolylines = currentPolylines.skip(1);
    polylines.addAll(nonPrimaryPolylines);

    if (currentPolylines.isNotEmpty) {
      final primaryPolyline = currentPolylines.first;
      final enhancedPrimaryPolyline = Polyline(
        polylineId: primaryPolyline.polylineId,
        points: primaryPolyline.points,
        color: Colors.green.shade500,
        width: 8,
        jointType: JointType.round,
        endCap: Cap.roundCap,
        startCap: Cap.roundCap,
        geodesic: true,
        zIndex: 2,
        visible: true,
      );

      polylines.add(enhancedPrimaryPolyline);
      debugPrint(
          '🟢 Re-added primary polyline with enhanced visibility (zIndex: 2, width: 8)');
    }

    update(['manifest_map']);

    if (mapController != null) {
      mapController!.moveCamera(CameraUpdate.scrollBy(1, 0)).then((_) {
        mapController!.moveCamera(CameraUpdate.scrollBy(-1, 0));
      });
    }
  }

  // Debug polylines
  void debugPolylines() {
    debugPrint('\n=== POLYLINE DEBUG INFO ===');
    debugPrint('Total polylines: ${polylines.length}');

    if (polylines.isEmpty) {
      debugPrint('⚠️ No polylines to display');
      return;
    }

    int i = 0;
    for (var polyline in polylines) {
      final isTopItem = i == 0;
      debugPrint('Polyline ${i + 1}: ID=${polyline.polylineId.value}');
      debugPrint('  - isTopItem: $isTopItem');
      debugPrint('  - width: ${polyline.width}');
      debugPrint('  - color: ${polyline.color}');
      debugPrint('  - points: ${polyline.points.length}');
      debugPrint('  - visible: ${polyline.visible}');
      i++;
    }

    debugPrint('Map controller initialized: ${mapController != null}');
    debugPrint('===========================\n');
  }

  // Create enhanced polylines
  void createEnhancedPolylines() {
    if (_isDisposed) {
      debugPrint('⚠️ Cannot enhance polylines - controller is disposed');
      return;
    }

    if (polylines.isEmpty) {
      debugPrint('⚠️ Cannot enhance polylines - no polylines exist');
      return;
    }

    debugPrint(
        '🔵 Creating enhanced polylines from ${polylines.length} existing polylines');

    final List<Polyline> polylineList = polylines.toList();
    final Set<Polyline> enhancedPolylines = {};

    for (int i = polylineList.length - 1; i >= 1; i--) {
      final p = polylineList[i];
      enhancedPolylines.add(
        _buildEnhancedPolyline(
          polyline: p,
          color: p.polylineId.value.contains('delivery')
              ? AppColors.PRIMARY_COLOR.withAlpha(130)
              : AppColors.PRIMARY_COLOR.withAlpha(130),
          zIndex: i,
        ),
      );
    }

    final primary = polylineList.first;
    if (primary.points.isNotEmpty) {
      debugPrint(
          '🟢 Adding enhanced primary polyline with ${primary.points.length} points');
      enhancedPolylines.add(
        _buildEnhancedPolyline(
          polyline: primary,
          color: AppColors.PRIMARY_COLOR,
          zIndex: 10,
        ),
      );
    } else {
      debugPrint('⚠️ Primary polyline has no points');
    }

    if (_isDisposed) {
      debugPrint(
          '⚠️ Controller disposed during polyline enhancement, aborting update');
      return;
    }

    polylines
      ..clear()
      ..addAll(enhancedPolylines);

    update(['manifest_map']);
    debugPrint('🔄 Forcing map redraw');
    _safeMapRefresh();
  }

  Polyline _buildEnhancedPolyline({
    required Polyline polyline,
    required Color color,
    required int zIndex,
  }) {
    return Polyline(
      polylineId: polyline.polylineId,
      points: polyline.points,
      color: color,
      width: 4,
      jointType: JointType.round,
      endCap: Cap.roundCap,
      startCap: Cap.roundCap,
      zIndex: zIndex,
      geodesic: true,
      visible: true,
    );
  }

  Future<void> _loadCustomIcons() async {
    if (pickupIcon != null &&
        dropoffIcon != null &&
        currentLocationIcon != null) {
      debugPrint('✅ Icons already loaded, skipping reload');
      return;
    }

    debugPrint(
        '🔵 Starting to load custom marker icons for manifest (Circular)');
    try {
      const double markerOutputSize = 80.0; // Increased size for visibility
      const double markerBorderWidth = 3.0;
      const double markerPadding = 10.0;

      // Load pickup icon
      debugPrint('🔄 Loading pickup icon: ${AppImages.restIcon}');
      // final Uint8List pickupCompositeBytes =
      //     await HelperFunctions().getCircularMarkerWithNestedImage(
      //   nestedImagePath: AppImages.restIcon,
      //   isNetworkImage: false,
      //   markerSize: markerOutputSize,
      //   backgroundColor: Colors.white,
      //   borderColor: AppColors.PRIMARY_COLOR,
      //   borderWidth: markerBorderWidth,
      //   padding: markerPadding,
      // );
      // pickupIcon = BitmapDescriptor.fromBytes(pickupCompositeBytes);
      debugPrint('✅ Pickup icon loaded successfully');

      // Load dropoff icon
      // debugPrint('🔄 Loading dropoff icon: ${AppImages.homePng}');
      // final Uint8List dropoffCompositeBytes =
      //     await HelperFunctions().getCircularMarkerWithNestedImage(
      //   nestedImagePath: AppImages.homePng,
      //   isNetworkImage: false,
      //   markerSize: markerOutputSize,
      //   backgroundColor: Colors.white,
      //   borderColor: AppColors.PRIMARY_COLOR,
      //   borderWidth: markerBorderWidth,
      //   padding: markerPadding,
      // );
      // dropoffIcon = BitmapDescriptor.fromBytes(dropoffCompositeBytes);
      debugPrint('✅ Dropoff icon loaded successfully');

      // Load current location icon
      debugPrint(
          '🔄 Loading current location icon: ${AppImages.navigationIcon}');
      final Uint8List currentLocationCompositeBytes =
          await HelperFunctions().getCircularMarkerWithNestedImage(
        nestedImagePath: AppImages.navigationIcon,
        isNetworkImage: false,
        markerSize: markerOutputSize,
        backgroundColor: Colors.blueAccent,
        borderColor: AppColors.PRIMARY_COLOR,
        borderWidth: markerBorderWidth,
        padding: markerPadding,
      );
      currentLocationIcon =
          BitmapDescriptor.fromBytes(currentLocationCompositeBytes);
      debugPrint('✅ Current location icon loaded successfully');

      iconsLoaded.value = true;
      debugPrint('✅ All custom circular marker icons loaded successfully');
    } catch (e, stackTrace) {
      debugPrint('❌ Error loading custom circular marker icons: $e');
      debugPrint('Stack trace: $stackTrace');
      pickupIcon =
          BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
      dropoffIcon =
          BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
      currentLocationIcon =
          BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
      iconsLoaded.value = true; // Avoid infinite loading
    }
  }

  // Refresh markers with custom icons
  void _refreshMarkersWithCustomIcons() async {
    debugPrint('Refreshing ${markers.length} markers with custom icons');
    final Set<Marker> updatedMarkers = <Marker>{};

    for (final marker in markers) {
      final markerId = marker.markerId.value;
      BitmapDescriptor icon;

      if (markerId == 'current_location') {
        icon = currentLocationIcon ??
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
      } else if (markerId.startsWith('manifest_')) {
        final itemId = markerId.substring('manifest_'.length);
        final item = selectedItem.value?.data?.id.toString() == itemId
            ? selectedItem.value
            : null;

        // debugPrint('🔄 Loading dropoff icon: ${AppImages.homePng}');
        final Uint8List dropoffCompositeBytes =
            await HelperFunctions().getCircularMarkerWithNestedImage(
          nestedImagePath: AppImages.homePng,
          isNetworkImage: false,
          markerSize: 80,
          backgroundColor: Colors.white,
          borderColor: AppColors.PRIMARY_COLOR,
          borderWidth: 3.0,
          padding: 10.0,
        );
        dropoffIcon = BitmapDescriptor.fromBytes(dropoffCompositeBytes);

        if (item != null && item.data == 'delivery') {
          icon = dropoffIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
        } else {
          icon = pickupIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
        }
      } else {
        icon =
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet);
      }

      updatedMarkers.add(
        Marker(
          markerId: marker.markerId,
          position: marker.position,
          infoWindow: marker.infoWindow,
          icon: icon,
          zIndex: marker.zIndex,
          visible: marker.visible,
          draggable: marker.draggable,
          consumeTapEvents: marker.consumeTapEvents,
          onTap: marker.onTap,
        ),
      );
    }

    markers.clear();
    markers.addAll(updatedMarkers);
    markers.refresh();
    update(['manifest_map']);
    debugPrint('Markers refreshed with custom icons');
  }

  // Safe map refresh
  Future<void> _safeMapRefresh() async {
    if (_isDisposed || mapController == null) {
      debugPrint('⚠️ Cannot refresh map - controller is disposed or null');
      return;
    }
    try {
      final visibleRegion = await mapController!.getVisibleRegion();
      await mapController!
          .animateCamera(CameraUpdate.newLatLngBounds(visibleRegion, 80.0));
      debugPrint('✅ Map refreshed successfully');
    } catch (e) {
      debugPrint('⚠️ Error refreshing map: $e');
    }
  }
  // Future<void> _safeMapRefresh() async {
  //   if (_isDisposed || mapController == null) {
  //     debugPrint('⚠️ Cannot refresh map - controller is disposed or null');
  //     return;
  //   }
  //
  //   bool isChannelValid = false;
  //   try {
  //     await mapController
  //         ?.getVisibleRegion()
  //         .timeout(const Duration(milliseconds: 200))
  //         .then((_) {
  //       isChannelValid = true;
  //       debugPrint('✅ Map channel validated before refresh');
  //     }).catchError((e) {
  //       debugPrint('❌ Map channel validation failed: $e');
  //     });
  //   } catch (e) {
  //     debugPrint('❌ Error validating map channel: $e');
  //     return;
  //   }
  //
  //   if (!isChannelValid || _isDisposed || mapController == null) {
  //     debugPrint('⚠️ Skipping map refresh - controller channel invalid');
  //     return;
  //   }
  //
  //   try {
  //     await mapController
  //         ?.moveCamera(CameraUpdate.scrollBy(0, 0))
  //         .timeout(const Duration(milliseconds: 300))
  //         .catchError((e) {
  //       debugPrint('⚠️ Safe map refresh failed: $e');
  //     });
  //     debugPrint('✅ Map refreshed successfully');
  //   } catch (e) {
  //     debugPrint('⚠️ Error refreshing map: $e');
  //   }
  // }

  // Test custom markers
  Future<void> testCustomMarkers() async {
    debugPrint('🔵 Testing custom markers');
    await _loadCustomIcons();

    if (currentLocation.value != null) {
      markers.clear();
      markers.add(
        Marker(
          markerId: const MarkerId('test_marker'),
          position: currentLocation.value!,
          icon: pickupIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: 'Test Pickup Marker'),
        ),
      );
      markers.add(
        Marker(
          markerId: const MarkerId('test_dropoff_marker'),
          position: LatLng(currentLocation.value!.latitude + 0.001,
              currentLocation.value!.longitude + 0.001),
          icon: dropoffIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'Test Dropoff Marker'),
        ),
      );
      markers.add(
        Marker(
          markerId: const MarkerId('test_current_location_marker'),
          position: LatLng(currentLocation.value!.latitude - 0.001,
              currentLocation.value!.longitude - 0.001),
          icon: currentLocationIcon ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          infoWindow: const InfoWindow(title: 'Test Current Location Marker'),
        ),
      );
      update(['manifest_map']);
      debugPrint('✅ Test markers added');
      await _safeMapRefresh();
    } else {
      debugPrint('⚠️ Cannot test markers: current location not available');
    }
  }
}
