import 'package:dropper/app_modules/ride_history/view/detail/rider_history_view_detail.dart';
import 'package:dropper/utils/Widgets/history_card.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/loader/app_loader.dart';

import '../controller/ride_history_controller.dart';

class RideHistoryView extends StatelessWidget {
  final String? rideId;
  late final RideController controller;

  RideHistoryView({super.key, this.rideId}) {
    debugPrint('Creating RideHistoryView with rideId: ${rideId ?? "none"}');

    // Using GetX tag to ensure each instance gets its own controller
    final String tag = DateTime.now().millisecondsSinceEpoch.toString();

    // Initialize controller with optional rideId
    controller = Get.put(RideController(rideId: rideId), tag: tag);
  }

  // Helper method to build transaction info rows
  Widget _buildTransactionInfoRow(String label, String value, IconData icon,
      {Color? textColor}) {
    return Row(
      children: [
        Icon(icon, size: 12, color: Colors.grey[600]),
        SizedBox(width: 4),
        AppText(
          text: label,
          size: AppDimensions.FONT_SIZE_11,
          color: Colors.grey[700],
          fontWeight: FontWeight.w500,
        ),
        SizedBox(width: 4),
        Expanded(
          child: AppText(
            text: value,
            size: AppDimensions.FONT_SIZE_11,
            color: Colors.grey[800],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(
          text: 'appTitle'.tr,
          size: AppDimensions.FONT_SIZE_20,
          color: AppColors.WHITE_COLOR,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
        backgroundColor: AppColors.PRIMARY_COLOR,
        elevation: 2,
        shadowColor: Colors.black12,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: customLoader(
              (AppColors.PRIMARY_COLOR),
            ),
          );
        }
        if (controller.newOrderList.isEmpty) {
          // Changed to check newOrderList
          debugPrint(
              'RideHistoryView: No orders to display. rideId=$rideId, selectedRideId=${controller.selectedRideId.value}');
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.history,
                  size: 100,
                  color: Colors.grey[300],
                ),
                vSizedBox(height: 16.0),
                AppText(
                  text: "noTripsYet".tr,
                  size: AppDimensions.FONT_SIZE_22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                vSizedBox(height: 8.0),
                AppText(
                  text: "bookFirstRide".tr,
                  size: AppDimensions.FONT_SIZE_16,
                  color: Colors.grey[600],
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                itemCount: controller.newOrderList.length,
                itemBuilder: (context, index) {
                  final ride = controller.newOrderList[index];
                  return AnimatedSlide(
                    offset: Offset.zero,
                    duration: Duration(milliseconds: 400),
                    child: Stack(
                      children: [
                        Card(
                          elevation: controller.selectedRideId.value ==
                                  ride.id.toString()
                              ? 1
                              : 1,
                          color: Theme.of(context).cardColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: Get.isDarkMode
                                  ? AppColors.DARK_PRIMARY_COLOR
                                  : AppColors.WHITE_COLOR,
                            ),
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 16.0),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              //  Get.to(() => RideDetailsView(ride: ride));
                              // Get.snackbar(
                              //   "tripDetails".tr,
                              //   "tripId"
                              //       .tr
                              //       .replaceFirst('@id', ride.id.toString()),
                              //   snackPosition: SnackPosition.BOTTOM,
                              //   backgroundColor: AppColors.PENDING_COLOR,
                              //   colorText: Colors.black87,
                              //   borderRadius: 10,
                              //   margin: const EdgeInsets.all(16),
                              //   duration: const Duration(milliseconds: 1500),
                              //   icon: const Icon(Icons.info_outline,
                              //       color: Colors.black87),
                              //   snackStyle: SnackStyle.FLOATING,
                              //   padding: const EdgeInsets.symmetric(
                              //       horizontal: 16, vertical: 12),
                              // );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              // AppText(
                                              //   text:
                                              //       '\$${ride.subTotal?.toStringAsFixed(2)}',
                                              //   color: Theme.of(context)
                                              //       .textTheme
                                              //       .bodyMedium
                                              //       ?.color,
                                              //   size: 18,
                                              //   fontWeight: FontWeight.w700,
                                              // ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: HistoryCard(
                                          ride: ride,
                                          onTap: () {
                                            // Get.to(() =>
                                            //     RideDetailsView(ride: ride));
                                          },
                                          isShowElevation: false,
                                          storeNameShow: false,
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      Row(
                                        children: [
                                          const Spacer(),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE8F5E9),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            // batch
                                            child: AppText(
                                              text: "completed".tr,
                                              size: AppDimensions.FONT_SIZE_12,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.green[800],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
