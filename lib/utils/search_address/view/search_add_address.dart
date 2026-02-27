import 'package:dropper/utils/Widgets/premissioin_helper.dart';
import 'package:dropper/utils/search_address/controller/search_location_controller.dart';
import 'package:dropper/utils/search_address/model/location_result_model.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../app_imports/app_imports.dart';
import '../../loader/app_loader.dart';
import 'widget/search_tile.dart';

class SearchAddAddress extends StatefulWidget {
  SearchAddAddress({
    Key? key,
  }) : super(key: key);

  @override
  State<SearchAddAddress> createState() => _SearchAddAddressState();
}

class _SearchAddAddressState extends State<SearchAddAddress> {
  final enterLocationController = Get.put(SearchLocationController());
  late LatLng selectedLatLng = const LatLng(37.7749, -122.4194); // Default to San Francisco coordinates
  LocationResult? selectedLocationResult;
  late GoogleMapController _controller;
  final deBouncer = Debouncer(milliseconds: 300);

  @override
  void initState() {
    super.initState();
    debugPrint(
        "initState: Starting initialization"); // Debug: Start of initState
    if (enterLocationController.lastSelectedLocation.value != null) {
      debugPrint(
          "initState: Using last selected location: ${enterLocationController.lastSelectedLocation.value}"); // Debug: Check persisted location
      selectedLatLng = LatLng(
        enterLocationController.lastSelectedLocation.value!.latitude!
            .toDouble(),
        enterLocationController.lastSelectedLocation.value!.longitude!
            .toDouble(),
      );
      selectedLocationResult =
          enterLocationController.lastSelectedLocation.value;
      enterLocationController.updateLatLong(
        selectedLatLng.latitude,
        selectedLatLng.longitude,
      );
      enterLocationController
          .updateAddressLocation(selectedLocationResult!.fullAddress);
      enterLocationController.addressController.value.text =
          selectedLocationResult!.fullAddress ?? "";
      debugPrint(
          "initState: SelectedLatLng set to $selectedLatLng, Address: ${selectedLocationResult!.fullAddress}"); // Debug: Confirm initial values
      Future.delayed(const Duration(milliseconds: 300), () {
        if (enterLocationController.mapController != null) {
          debugPrint(
              "initState: Animating map to $selectedLatLng"); // Debug: Map animation
          enterLocationController.mapController!.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: selectedLatLng, zoom: 18),
            ),
          );
        } else {
          debugPrint(
              "initState: Map controller is null during initial animation"); // Debug: Map controller issue
        }
      });
    } else {
      debugPrint(
          "initState: No persisted location, calling initLocation"); // Debug: Fallback to initLocation
      initLocation();
    }
  }

  @override
  void dispose() {
    debugPrint("dispose: Disposing debouncer and widget"); // Debug: Disposal
    deBouncer.dispose();
    super.dispose();
  }

  Future<void> initLocation() async {
    debugPrint(
        "initLocation: Starting location initialization"); // Debug: Start of location fetch
    enterLocationController.updateLoading(true);

    final LatLng? latLng = await PermissionHelper.getCurrentLocationIfPermitted(
      onError: (msg) {
        debugPrint(
            "initLocation: Permission error - $msg"); // Debug: Permission error
        customSnackBar(title: msg);
      },
    );

    if (latLng != null) {
      debugPrint(
          "initLocation: Got location - Lat: ${latLng.latitude}, Lng: ${latLng.longitude}"); // Debug: Location retrieved
      selectedLatLng = latLng;
      enterLocationController.updateLatLong(
        selectedLatLng.latitude,
        selectedLatLng.longitude,
      );

      await Future.delayed(const Duration(milliseconds: 300));
      final address = await enterLocationController.getAddressFromLatLng(
        selectedLatLng.latitude,
        selectedLatLng.longitude,
      );

      if (address != null) {
        debugPrint(
            "initLocation: Address fetched - ${address.fullAddress}"); // Debug: Address retrieved
        enterLocationController.updateAddressLocation(address.fullAddress);
        enterLocationController.addressController.value.text =
            address.fullAddress ?? "";
        selectedLocationResult = LocationResult(
          latitude: selectedLatLng.latitude,
          longitude: selectedLatLng.longitude,
          fullAddress: address.fullAddress ?? "",
          city: address.city ?? "",
          country: address.country ?? "",
          zipCode: address.zipCode ?? "",
        );
        debugPrint(
            "initLocation: SelectedLocationResult set - $selectedLocationResult"); // Debug: Location result
      } else {
        debugPrint(
            "initLocation: Failed to fetch address for $selectedLatLng"); // Debug: Address fetch failure
      }

      if (enterLocationController.mapController != null) {
        debugPrint(
            "initLocation: Animating map to $selectedLatLng"); // Debug: Map animation
        await enterLocationController.mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: selectedLatLng, zoom: 18),
          ),
        );
      } else {
        debugPrint(
            "initLocation: Map controller is null"); // Debug: Map controller issue
      }
    } else {
      debugPrint(
          "initLocation: Failed to retrieve current location"); // Debug: Location retrieval failure
      customSnackBar(
        title:
            "Could not retrieve current location. Please ensure location services are enabled and permissions granted.",
      );
    }

    enterLocationController.updateLoading(false);
    debugPrint("initLocation: Completed"); // Debug: End of initLocation
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          children: [
            // Custom App Bar
            PrimaryAppBar(
              prefixColor: AppColors.BLACK,
              appBarColor: AppColors.transparent,
            ),
            Expanded(
              child: Obx(() {
                debugPrint(
                    "build: isLoading = ${enterLocationController.isLoading.value}"); // Debug: Loading state
                return enterLocationController.isLoading.isTrue
                    ? Center(child: customLoader(AppColors.PRIMARY_COLOR))
                    : Padding(
                        padding: AppPaddings.defaultPadding,
                        child: Column(
                          children: [
                            Obx(() {
                              debugPrint(
                                  "build: AddressController text = ${enterLocationController.addressController.value.text}"); // Debug: Text field state
                              return AppTextField(
                                borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                                hint: enterLocationController
                                        .addressController.value.text.isEmpty
                                    ? "search location".tr
                                    : enterLocationController
                                        .addressController.value.text
                                        .toString(),
                                onChanged: (val) {
                                  debugPrint(
                                      "onChanged: Search input - $val"); // Debug: Search input
                                  deBouncer.run(() async {
                                    debugPrint(
                                        "onChanged: Debounced search triggered for '$val'"); // Debug: Debouncer triggered
                                    if (val.isNotEmpty) {
                                      enterLocationController
                                          .updateStatus(true);
                                      enterLocationController
                                          .updateLocationTile(true);
                                      enterLocationController
                                          .placePredictionsList
                                          .clear();
                                      debugPrint(
                                          "onChanged: Cleared predictions list"); // Debug: List cleared

                                      enterLocationController.findPlaces(
                                        placeName: val,
                                        latitude: selectedLatLng.latitude,
                                        longitude: selectedLatLng.longitude,
                                      );
                                      debugPrint(
                                          "onChanged: Predictions fetched - ${enterLocationController.placePredictionsList.length} results"); // Debug: Predictions count

                                      if (enterLocationController
                                          .placePredictionsList.isNotEmpty) {
                                        final firstPrediction =
                                            enterLocationController
                                                .placePredictionsList[0];
                                        debugPrint(
                                            "onChanged: First prediction - ${firstPrediction.mainText}"); // Debug: First prediction
                                        try {
                                          await enterLocationController
                                              .getLatLongWithPlaceId(
                                                  firstPrediction.placeId
                                                      .toString());
                                          debugPrint(
                                              "onChanged: Got LatLng - Lat: ${enterLocationController.lat.value}, Lng: ${enterLocationController.lang.value}"); // Debug: LatLng from placeId
                                          selectedLatLng = LatLng(
                                            enterLocationController.lat.value,
                                            enterLocationController.lang.value,
                                          );

                                          final address =
                                              await enterLocationController
                                                  .getAddressFromLatLng(
                                            selectedLatLng.latitude,
                                            selectedLatLng.longitude,
                                          );
                                          debugPrint(
                                              "onChanged: Address fetched - ${address?.fullAddress}"); // Debug: Address from LatLng
                                          if (address != null) {
                                            enterLocationController
                                                .updateAddressLocation(
                                                    address.fullAddress);
                                            enterLocationController
                                                    .addressController
                                                    .value
                                                    .text =
                                                address.fullAddress ?? "";
                                            selectedLocationResult =
                                                LocationResult(
                                              latitude: selectedLatLng.latitude,
                                              longitude:
                                                  selectedLatLng.longitude,
                                              fullAddress:
                                                  address.fullAddress ?? "",
                                              city: address.city ?? "",
                                              country: address.country ?? "",
                                              zipCode: address.zipCode ?? "",
                                            );
                                            debugPrint(
                                                "onChanged: SelectedLocationResult updated - $selectedLocationResult"); // Debug: Location result
                                          }

                                          if (enterLocationController
                                                  .mapController !=
                                              null) {
                                            debugPrint(
                                                "onChanged: Animating map to $selectedLatLng"); // Debug: Map animation
                                            await enterLocationController
                                                .mapController!
                                                .animateCamera(
                                              CameraUpdate.newCameraPosition(
                                                CameraPosition(
                                                    target: selectedLatLng,
                                                    zoom: 18),
                                              ),
                                            );
                                          } else {
                                            debugPrint(
                                                "onChanged: Map controller is null"); // Debug: Map controller issue
                                          }
                                        } catch (e) {
                                          debugPrint(
                                              "onChanged: Error fetching place details - $e"); // Debug: API error
                                          customSnackBar(
                                              title:
                                                  "Failed to load location details: $e");
                                        }
                                      } else {
                                        debugPrint(
                                            "onChanged: No predictions found for '$val'"); // Debug: Empty predictions
                                        // customSnackBar(
                                        //     title:
                                        //         "No locations found for '$val'");
                                      }
                                    } else {
                                      debugPrint(
                                          "onChanged: Empty input, resetting state"); // Debug: Empty input
                                      enterLocationController
                                          .updateStatus(false);
                                      enterLocationController
                                          .updateLocationTile(false);
                                      enterLocationController
                                          .placePredictionsList
                                          .clear();
                                    }
                                    setState(() {});
                                  });
                                },
                                controller: enterLocationController
                                    .addressController.value,
                                isSuffix: true,
                                suffixIcon: enterLocationController
                                            .checkController.value ==
                                        false
                                    ? const SizedBox.shrink()
                                    : InkWell(
                                        onTap: () {
                                          debugPrint(
                                              "suffixIcon: Clearing search input"); // Debug: Clear button
                                          enterLocationController.mapController!
                                              .animateCamera(
                                            CameraUpdate.newCameraPosition(
                                              CameraPosition(
                                                  target: selectedLatLng,
                                                  zoom: 18),
                                            ),
                                          );
                                          enterLocationController
                                              .addressController
                                              .value
                                              .text = '';
                                          enterLocationController
                                              .updateStatus(false);
                                          enterLocationController
                                              .updateLocationTile(false);
                                          enterLocationController
                                              .placePredictionsList
                                              .clear();
                                        },
                                        child: Icon(
                                          Icons.close,
                                          color: AppColors.GRAY,
                                        ),
                                      ),
                              );
                            }),
                            vSizedBox(),
                            Expanded(
                              child: Stack(
                                children: [
                                  // GoogleMap widget with proper error handling
                                  Builder(
                                    builder: (context) {
                                      debugPrint('SearchAddAddress: Building GoogleMap with coordinates: $selectedLatLng');
                                      
                                      try {
                                        return GoogleMap(
                                          key: const ValueKey('search_google_map'),
                                          initialCameraPosition: CameraPosition(
                                            target: selectedLatLng,
                                            zoom: 18,
                                          ),
                                          onMapCreated: (controller) {
                                            debugPrint("SearchAddAddress: Map controller initialized");
                                            _controller = controller;
                                            enterLocationController.mapController = controller;
                                            
                                            // Only animate if we have a real location (not default)
                                            if (selectedLatLng.latitude != 37.7749 ||
                                                selectedLatLng.longitude != -122.4194) {
                                              debugPrint("SearchAddAddress: Animating to $selectedLatLng");
                                              _controller.animateCamera(
                                                CameraUpdate.newCameraPosition(
                                                  CameraPosition(
                                                      target: selectedLatLng,
                                                      zoom: 18),
                                                ),
                                              );
                                            }
                                          },
                                          myLocationEnabled: true,
                                          myLocationButtonEnabled: true,
                                          zoomControlsEnabled: false,
                                          onCameraMove: (position) {
                                            selectedLatLng = position.target;
                                          },
                                          onCameraIdle: () async {
                                            debugPrint("SearchAddAddress: Camera stopped at $selectedLatLng");
                                            await Future.delayed(const Duration(milliseconds: 200));
                                            
                                            // Only fetch address if coordinates changed significantly
                                            if ((selectedLatLng.latitude - enterLocationController.lat.value).abs() > 0.0001 ||
                                                (selectedLatLng.longitude - enterLocationController.lang.value).abs() > 0.0001) {
                                              try {
                                                final address = await enterLocationController.getAddressFromLatLng(
                                                  selectedLatLng.latitude,
                                                  selectedLatLng.longitude,
                                                );
                                                
                                                if (address != null) {
                                                  enterLocationController.updateLatLong(
                                                    selectedLatLng.latitude,
                                                    selectedLatLng.longitude,
                                                  );
                                                  enterLocationController.updateAddressLocation(address.fullAddress);
                                                  enterLocationController.addressController.value.text = address.fullAddress ?? "";
                                                  selectedLocationResult = LocationResult(
                                                    latitude: selectedLatLng.latitude,
                                                    longitude: selectedLatLng.longitude,
                                                    fullAddress: address.fullAddress ?? "",
                                                    city: address.city ?? "",
                                                    country: address.country ?? "",
                                                    zipCode: address.zipCode ?? "",
                                                  );
                                                }
                                              } catch (e) {
                                                debugPrint("SearchAddAddress: Error fetching address - $e");
                                              }
                                              setState(() {});
                                            }
                                          },
                                        );
                                      } catch (e) {
                                        debugPrint('SearchAddAddress: Error creating GoogleMap: $e');
                                        return Container(
                                          height: 300,
                                          color: Colors.red[100],
                                          child: Center(
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                const Icon(Icons.error, color: Colors.red, size: 48),
                                                const SizedBox(height: 16),
                                                Text(
                                                  'Map Error: $e',
                                                  style: const TextStyle(color: Colors.red),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  Center(
                                    child: Icon(
                                      Icons.location_pin,
                                      color: AppColors.PRIMARY_COLOR,
                                      size: 40,
                                    ),
                                  ),
                                  Obx(() {
                                    return enterLocationController.showSearch.value
                                        ? ListView.builder(
                                            shrinkWrap: true,
                                            padding: EdgeInsets.zero,
                                            physics: const BouncingScrollPhysics(),
                                            itemCount: enterLocationController
                                                .placePredictionsList.length,
                                            itemBuilder: (context, i) {
                                              return Container(
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context).cardColor,
                                                ),
                                                child: PredTile(
                                                  placePredictions:
                                                      enterLocationController
                                                          .placePredictionsList[i],
                                                  ontap: () async {
                                                    FocusManager.instance.primaryFocus
                                                        ?.unfocus();
                                                    enterLocationController
                                                        .updateFromMap(false);
                                                    enterLocationController
                                                        .updateLocationTile(false);
                                                    enterLocationController
                                                        .isUserSelectedLocation.value = true;
                                                    
                                                    try {
                                                      await enterLocationController
                                                          .getLatLongWithPlaceId(
                                                        enterLocationController
                                                            .placePredictionsList[i]
                                                            .placeId
                                                            .toString(),
                                                      );
                                                      
                                                      selectedLatLng = LatLng(
                                                        enterLocationController.lat.value,
                                                        enterLocationController.lang.value,
                                                      );

                                                      final address = await enterLocationController
                                                          .getAddressFromLatLng(
                                                        selectedLatLng.latitude,
                                                        selectedLatLng.longitude,
                                                      );
                                                      
                                                      if (address != null) {
                                                        enterLocationController
                                                            .updateAddressLocation(
                                                                address.fullAddress);
                                                        enterLocationController
                                                            .addressController.value.text =
                                                            address.fullAddress ?? "";
                                                        selectedLocationResult = LocationResult(
                                                          latitude: selectedLatLng.latitude,
                                                          longitude: selectedLatLng.longitude,
                                                          fullAddress: address.fullAddress ?? "",
                                                          city: address.city ?? "",
                                                          country: address.country ?? "",
                                                          zipCode: address.zipCode ?? "",
                                                        );
                                                        enterLocationController
                                                            .updateLastSelectedLocation(
                                                                selectedLocationResult!);
                                                        
                                                        if (_controller != null) {
                                                          await _controller.animateCamera(
                                                            CameraUpdate.newCameraPosition(
                                                              CameraPosition(
                                                                  target: selectedLatLng,
                                                                  zoom: 18),
                                                            ),
                                                          );
                                                        }
                                                      }
                                                    } catch (e) {
                                                      debugPrint("PredTile: Error - $e");
                                                      customSnackBar(
                                                          title: "Failed to load location details: $e");
                                                    } finally {
                                                      setState(() {});
                                                    }
                                                  },
                                                ),
                                              );
                                            },
                                          )
                                        : const SizedBox.shrink();
                                  }),
                                ],
                              ),
                            ),
                            vSizedBox(),
                            Obx(() {
                              return enterLocationController.showSearch.value
                                  ? const SizedBox.shrink()
                                  : AppButton(
                                      paddingButton: 1,
                                      isCenter: true,
                                      buttonWidth: Get.width,
                                      buttonRadius: BorderRadius.circular(100),
                                      buttonName: 'Save',
                                      buttonColor: AppColors.PRIMARY_COLOR,
                                      textColor: AppColors.WHITE_COLOR,
                                      onTap: () {
                                        if (selectedLocationResult == null ||
                                            (selectedLocationResult!.latitude == 37.7749 &&
                                                selectedLocationResult!.longitude == -122.4194 &&
                                                selectedLocationResult!.fullAddress == null)) {
                                          customSnackBar(
                                              title: "Please wait for the map to load or select a location.");
                                          return;
                                        }
                                        Get.back(result: selectedLocationResult);
                                      },
                                    );
                            })
                          ],
                        ),
                      );
              }),
            ),
            vSizedBox()
          ],
        ),
      ),
    );
  }
}

class Debouncer {
  final int milliseconds;
  VoidCallback? action;
  Timer? _timer;

  Debouncer({this.milliseconds = 300});

  void run(VoidCallback action) {
    debugPrint("Debouncer: Scheduling action with ${milliseconds}ms delay");
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), () {
      debugPrint("Debouncer: Executing action");
      action();
    });
  }

  void dispose() {
    debugPrint("Debouncer: Disposing timer");
    _timer?.cancel();
  }
}
