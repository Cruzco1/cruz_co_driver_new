import 'package:dropper/Utils/Loader/app_loader.dart';
import 'package:dropper/app_modules/dashboard/view/order/widgets/order_flow_widget.dart';
import 'package:dropper/app_modules/earning/controller/earning_controller.dart';
import 'package:dropper/app_modules/manifest/controller/manifest_controller.dart';
import 'package:dropper/utils/Widgets/history_card.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../utils/Widgets/custom_google_map.dart';
import '../../../home/model/new_order_model.dart';
import 'controller/ride_detail_controller.dart';

class RideDetailsView extends StatelessWidget {
  final NewOrder? ride;

  RideDetailsView({super.key, this.ride});

  // Request location permission
  Future<void> _requestPermission() async {
    final status = await Permission.locationWhenInUse.request();
    if (!status.isGranted) {
      Get.snackbar('Permission Required',
          'Location permission is required to show the map.',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  double _calculateZoomLevel(double mapHeight) {
    // Example logic: Adjust zoom based on map height
    if (mapHeight < 0.3) {
      return 1.0; // Zoom out when map is small
    } else if (mapHeight < 0.5) {
      return 2.0; // Slightly zoomed out
    } else {
      return 3.0; // Default zoom
    }
  }

  final random = Random();
  final randomItemCount = Random().nextInt(5) + 1;

  @override
  Widget build(BuildContext context) {
    final String uniqueId = key?.toString() ?? hashCode.toString();
    Get.put(RideDetailsController(ride: ride!), tag: uniqueId);
    Get.put(
      EarningController(
        newOrderList: ride,
      ),
      tag: 'earningController',
    );

    // Request location permission
    _requestPermission();

    return GetBuilder<RideDetailsController>(
      tag: uniqueId,
      init: RideDetailsController(ride: ride!),
      builder: (controller) {
        return Scaffold(
            body: NotificationListener<DraggableScrollableNotification>(
              onNotification: (notification) {
                controller.mapHeight.value = 1.0 - notification.extent;
                return true;
              },
              child: Stack(
                children: [
                  controller.isLoading.value
                      ? Center(child: customLoader(AppColors.PRIMARY_COLOR))
                      : Obx(() {
                          return SizedBox(
                            width: Get.width,
                            height: MediaQuery.of(context).size.height *
                                controller.mapHeight.value,
                            child: controller.isLoading.value
                                ? Center(
                                    child:
                                        customLoader(AppColors.PRIMARY_COLOR))
                                : CustomGoogleMap(
                                    key: ValueKey(ride!.id),
                                    initialCameraPosition: CameraPosition(
                                      target: controller.initialLatLng,
                                      zoom: _calculateZoomLevel(
                                          controller.mapHeight.value),
                                    ),
                                    markers: controller.markers,
                                    polylines: controller.polylines,
                                    showMyLocationButton: true,
                                    showMyLocation: true,
                                    onMapCreated: controller.onMapCreated,
                                    padding: EdgeInsets.zero,
                                    mapType: MapType.normal,
                                    zoomControlsEnabled: true,
                                    zoomGesturesEnabled: true,
                                  ),
                          );
                        }),
                  DraggableScrollableActuator(
                    child: DraggableScrollableSheet(
                      initialChildSize: 0.55,
                      minChildSize: 0.3,
                      maxChildSize: 0.95,
                      builder: (context, scrollController) {
                        return Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(20)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, -2),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            controller: scrollController,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Drag handle
                                  Center(
                                    child: Container(
                                      width: 40,
                                      height: 4,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                  ),

                                  Container(
                                    padding: const EdgeInsets.all(16.0),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(12),
                                      // boxShadow: [
                                      //   BoxShadow(
                                      //     color: Colors.black12,
                                      //     blurRadius: 6,
                                      //     offset: Offset(0, 2),
                                      //   ),
                                      // ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "tripId".tr.replaceFirst('@id',
                                                  ride!.id.toString() ?? 'N/A'),
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.PRIMARY_COLOR,
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 6),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFE8F5E9),
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              child: Text(
                                                "completed".tr,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.green[800],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        HistoryCard(
                                          ride: ride!,
                                          onTap: () {
                                            // Get.to(() =>
                                            //     RideDetailsView(ride: ride));
                                          },
                                          isShowElevation: false,
                                          storeNameShow: false,
                                        ),
                                        // Pickup Location with Icon
                                      ],
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0),
                                    child:
                                        pickupDropOffOrderDetailOrderFlowMainWidget2(
                                            randomCount: randomItemCount,
                                            isShowButton: false,
                                            isConfirm: true,
                                            packagesOrderData: null,
                                            isDelivery: false,
                                            order: null,
                                            manifest: Get.put(
                                                ManifestController(),
                                                tag: 'manifestController'),
                                            onResArrived: () {
                                              // if (widget.manifestDetailController
                                              //         .getDropOff ==
                                              //     false) {
                                              //   widget.manifestDetailController
                                              //       .setDropOff = true;
                                              // } else {
                                              //   _showConfirmationSheet(context);
                                              // }
                                            },
                                            arrived: () {
                                              //   if (widget.manifestDetailController
                                              //           .getDropOff ==
                                              //       false) {
                                              //     widget.manifestDetailController
                                              //         .setDropOff = true;
                                              //   } else {
                                              //     _showConfirmationSheet(context);
                                              //   }
                                              // },
                                              // isDropOff: true,
                                            }),
                                  ),
                                  // vSizedBox(height: 16.0),
                                  // Date & Time
                                  // _buildDetailRow(
                                  //   "dateTime".tr,
                                  //   ride.dateTime.toString() ?? 'N/A',
                                  //   Icons.calendar_today,
                                  // ),
                                  // Divider(
                                  //   height: 5,
                                  //   color: AppColors.GRAY,
                                  // ),
                                  // // Driver info
                                  // _buildDetailRow(
                                  //   "driverName".tr,
                                  //   ride.driverName ?? 'N/A',
                                  //   Icons.person,
                                  // ),
                                  // Divider(
                                  //   height: 5,
                                  //   color: AppColors.GRAY,
                                  // ),
                                  // // Distance and Duration
                                  // _buildDetailRow(
                                  //   "distance".tr,
                                  //   '${(ride.distance ?? 0.0).toStringAsFixed(1)} ${"miles".tr}',
                                  //   Icons.straighten,
                                  // ),
                                  // const SizedBox(height: 16),
                                  // _buildDetailRow(
                                  //   "duration".tr,
                                  //   '${ride.duration ?? 0} ${"minutes".tr}',
                                  //   Icons.timer,
                                  // ),
                                  // Divider(
                                  //   height: 5,
                                  //   color: AppColors.GRAY,
                                  // ),
                                  // // Payment and Vehicle
                                  // _buildDetailRow(
                                  //   "paymentMethod".tr,
                                  //   (ride.paymentMethod == 'Cash'
                                  //           ? "cash".tr
                                  //           : "card".tr) ??
                                  //       'N/A',
                                  //   Icons.payment,
                                  // ),
                                  // const SizedBox(height: 16),
                                  // _buildDetailRow(
                                  //   "vehicleType".tr,
                                  //   (ride.vehicleType == 'Sedan'
                                  //           ? "sedan".tr
                                  //           : "suv".tr) ??
                                  //       'N/A',
                                  //   Icons.directions_car,
                                  // ),
                                  // Divider(
                                  //   height: 5,
                                  //   color: AppColors.GRAY,
                                  // ),
                                  // // Rating
                                  // _buildDetailRow(
                                  //   "rating".tr,
                                  //   '${(ride.rating ?? 0.0).toStringAsFixed(1)} ★',
                                  //   Icons.star,
                                  // ),
                                  // const Divider(height: 32),
                                  // // Order Summary
                                  // Text(
                                  //   "orderSummary".tr,
                                  //   style: const TextStyle(                              //     fontSize: 18,
                                  //     fontWeight: FontWeight.w700,
                                  //     color: Colors.black87,
                                  //   ),
                                  // ),
                                  // SvgPicture.asset('assets/images/svg/orders.svg'),

                                  // SizedBox(
                                  //   height: 4.0,
                                  // ),
                                  // buildItemListWithPrices(),
                                  // const SizedBox(height: 15.0),
                                  // AppText(
                                  //     text: "Order Summary",
                                  //     fontWeight: FontWeight.bold),
                                  // SizedBox(
                                  //   height: 8.0,
                                  // ),
                                  // _buildSummaryRow(
                                  //   "subtotal".tr,
                                  //   '\$${(ride.fare ?? 0.0).toStringAsFixed(2)}',
                                  // ),

                                  _buildSummaryRow(
                                    "subtotal".tr,
                                    '\$${(double.parse(ride!.subTotal.toString()) ?? 0.0).toStringAsFixed(2)}',
                                    isBold: true,
                                  ),
                                  // _buildSummaryRow(
                                  //   "deliveryFee".tr,
                                  //   '\$${(ride!.restaurant!.deliveryFee ?? 0.0).toStringAsFixed(2)}',
                                  // ),
                                  _buildSummaryRow(
                                    "serviceFee".tr,
                                    '\$${(ride!.serviceFee ?? 0.0).toStringAsFixed(2)}',
                                  ),

                                  // _buildSummaryRow(
                                  //   "Tip".tr,
                                  //   '\$${(ride!.driverTip ?? 0.0).toStringAsFixed(2)}',
                                  // ),

                                  // _buildSummaryRow(
                                  //   "total".tr,
                                  //   '\$${(((ride!.total)! + (ride!.restaurant!.deliveryFee ?? 0.0) + (ride!.serviceFee ?? 0.0) + (ride!.driverTip ?? 0.0)).toStringAsFixed(2))}',
                                  //   isBold: true,
                                  // ),

                                  const SizedBox(height: 50),
                                  // Go back button
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Padding(
              padding: AppPaddings.defaultPadding,
              child: AppButton(
                buttonWidth: Get.width,
                buttonName: "goBack".tr,
                buttonColor: const Color(0xFF2F4F4F),
                textColor: AppColors.WHITE_COLOR,
                onTap: () => Get.back(),
              ),
            ));
      },
    );
  }

  Widget buildItemListWithPrices() {
    final List<Map<String, dynamic>> items = [
      {'quantity': '3x', 'name': 'Butter Lage', 'price': 12.99},
      {'quantity': '2x', 'name': 'Milk Pack', 'price': 4.50},
      {'quantity': '1x', 'name': 'Eggs (Dozen)', 'price': 3.75},
      {'quantity': '4x', 'name': 'Bread Loaf', 'price': 2.99},
    ];

    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Row(
            children: [
              // Quantity
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: AppColors.PRIMARY_COLOR.withAlpha(50),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  item['quantity'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Item Name
              Expanded(
                child: Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),

              // Price
              // Text(
              //   '\$${item['price'].toStringAsFixed(2)}',
              //   style: const TextStyle(
              //     fontSize: 16,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSummaryRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: AppDimensions.FONT_SIZE_16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: title,
            size: 16,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: Colors.black87,
          ),
          AppText(
            text: value,
            size: 16,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: Colors.black87,
          ),
        ],
      ),
    );
  }
}
