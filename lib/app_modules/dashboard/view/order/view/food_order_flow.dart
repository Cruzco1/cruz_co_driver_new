// import 'package:dropper/Utils/Loader/app_loader.dart';
// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
// import 'package:dropper/data/data_sources/logged_in_user_data.dart';
import 'package:get/get.dart';

import '../../../../../data/data_sources/logged_in_user_data.dart';
import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../../utils/loader/app_loader.dart';
import '../../../../ChatModule/Chat/Screen/ChatScreen.dart';
import '../../../../app_map/controller/google_map_controller.dart';
import '../../../../app_map/view/google_map_view.dart';
import '../../../../order_detail/controller/order_detail_controller.dart';
import '../widgets/food_order_flow_widgets.dart';
import 'cancel_reason_view.dart';

class FoodOrderFlow extends StatefulWidget {
  FoodOrderFlow({super.key});

  @override
  State<FoodOrderFlow> createState() => _FoodOrderFlowState();
}

class _FoodOrderFlowState extends State<FoodOrderFlow> {
  // FoodOrder? foodOrderData = Get.arguments;
  final controller = Get.put(OrderDetailController());
  var mapController = Get.put(MapController());

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      // await controller.getOrderDetails(orderId: Get.arguments ?? '');
    }).then((value) {
      if (controller.foodOrderData.value!.status == 'accepted' ||
          controller.foodOrderData.value!.status == 'pending' ||
          controller.foodOrderData.value!.status == 'assign') {
        Future.delayed(const Duration(seconds: 1), () {
          mapController
              .drawPolyLine(
            context,
            destinationlang: double.parse(
                controller.foodOrderData.value!.restaurant!.longitude!),
            destinationLat: double.parse(
                controller.foodOrderData.value!.restaurant!.latitude!),
          )
              .then((value) {
            setState(() {});
          });
        });
      } else {
        Future.delayed(const Duration(seconds: 1), () {
          mapController
              .drawPolyLine(
            context,
            originLong: double.parse(
                controller.foodOrderData.value!.restaurant!.longitude!),
            originLat: double.parse(
                controller.foodOrderData.value!.restaurant!.latitude!),
            destinationlang: double.parse(controller.foodOrderData.value!.dLng!),
            destinationLat: double.parse(controller.foodOrderData.value!.dLat!),
          )
              .then((value) {
            setState(() {});
          });
        });
      }
    });

    // foodOrderData.value = Get.arguments;
    // debugPrint('this is status ${foodOrderData.value!.status}');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Obx(() {
          return controller.isLoading.isTrue
              ? customLoader(AppColors.PRIMARY_COLOR)
              : Stack(
                  children: [
                    CustomScrollView(
                      slivers: [
                        SliverAppBar(
                          pinned: false,
                          expandedHeight: Get.height / 1.5,
                          automaticallyImplyLeading: false,
                          flexibleSpace: Stack(
                            children: [
                              FlexibleSpaceBar(
                                  collapseMode: CollapseMode.parallax,
                                  background: Padding(
                                    padding:
                                        EdgeInsets.only(top: Get.height * .13),
                                    child: AppGoogleMap(
                                      isPolyLine: true,
                                    ),
                                  )),
                              Positioned(
                                bottom: -10,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 20,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(40),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                color: AppColors.WHITE_COLOR,
                                borderRadius: AppBorderRadius.BORDER_RADIUS_12),
                            child: Padding(
                                padding: AppPaddings.defaultPadding,
                                child: controller.foodOrderData.value?.status ==
                                        'assign'
                                    ? foodOrderFlowMainWidget(
                                        // packagesOrderData: packagesOrderData,
                                        chatWithDriverTap: () {
                                          debugPrint(
                                              "restaurant image: ${UserData.instance.baseUrl}${controller.foodOrderData.value!.restaurant!.coverImage}");
                                          Get.to(() => ChatScren(
                                                orderId: controller
                                                    .foodOrderData.value!.id
                                                    .toString(),
                                                myFcm: UserData
                                                    .instance
                                                    .userData!
                                                    .driver
                                                    .deviceToken,
                                                targetFcmToken: "",
                                                currentid: UserData.instance
                                                    .userData!.driver.id
                                                    .toString(),
                                                image:
                                                    "${UserData.instance.baseUrl}${controller.foodOrderData.value!.restaurant!.coverImage}",
                                                name: controller.foodOrderData
                                                    .value!.restaurant!.name,
                                                receiverId: controller
                                                    .foodOrderData
                                                    .value!
                                                    .restaurantId
                                                    .toString(),
                                                isChatDriver: true,
                                              ));
                                        },
                                        foodOrderData:
                                            controller.foodOrderData.value,
                                        acceptOnTap: () {
                                          // controller.updateOrderStatus(
                                          //     context,
                                          //     "accepted",
                                          //     controller.foodOrderData.value!.id
                                          //         .toString(),
                                          //     'food');

                                          controller.foodOrderData.value!
                                              .status = 'accepted';

                                          Future.delayed(
                                              const Duration(seconds: 1), () {
                                            mapController
                                                .drawPolyLine(
                                              context,
                                              destinationlang: double.parse(
                                                  controller
                                                      .foodOrderData
                                                      .value!
                                                      .restaurant!
                                                      .longitude!),
                                              destinationLat: double.parse(
                                                  controller
                                                      .foodOrderData
                                                      .value!
                                                      .restaurant!
                                                      .latitude!),
                                            )
                                                .then((value) {
                                              setState(() {});
                                            });
                                          });
                                        },
                                        cancelOnTap: () async {
                                          // await controller.getCancelReasons();
                                          Get.to(CancelReasonView(
                                            data:
                                                controller.foodOrderData.value,
                                          ));
                                        })
                                    : foodPickDropOffOrderFlowMainWidget(
                                        foodOrderData:
                                            controller.foodOrderData.value,
                                        // readyToPick: () {
                                        //   controller.updateOrderStatus(
                                        //       context,
                                        //       "picked_up",
                                        //       controller.foodOrderData.value!.id
                                        //           .toString(),
                                        //       'food');
                                        //
                                        //   controller.foodOrderData.value!
                                        //       .status = 'picked_up';
                                        //   setState(() {});
                                        // },
                                        isReadyToPick: controller.foodOrderData
                                                    .value !.status ==
                                                'ready_pickup'
                                            ? true
                                            : false,
                                        onResArrived: () {
                                          Future.delayed(
                                              const Duration(microseconds: 500),
                                              () {
                                            setState(() {
                                              controller.foodOrderData.value!
                                                  .status = 'dropped_off';
                                            });
                                            // controller.updateOrderStatus(
                                            //     context,
                                            //     "picked_up",
                                            //     controller
                                            //         .foodOrderData.value!.id
                                            //         .toString(),
                                            //     "food",
                                            //     paymentMode: controller
                                            //         .foodOrderData
                                            //         .value!
                                            //         .payment!
                                            //         .paymentMode!);
                                          });

                                          Future.delayed(
                                              const Duration(seconds: 1), () {
                                            mapController
                                                .drawPolyLine(
                                              context,
                                              originLong: double.parse(
                                                  controller
                                                      .foodOrderData
                                                      .value!
                                                      .restaurant!
                                                      .longitude!),
                                              originLat: double.parse(controller
                                                  .foodOrderData
                                                  .value!
                                                  .restaurant!
                                                  .latitude!),
                                              destinationlang: double.parse(
                                                  controller.foodOrderData
                                                      .value!.dLng!),
                                              destinationLat: double.parse(
                                                  controller.foodOrderData
                                                      .value!.dLat!),
                                            )
                                                .then((value) {
                                              setState(() {});
                                            });
                                          });
                                        },
                                        arrived: () {
                                          controller.updateOrderId(controller
                                              .foodOrderData.value!.id
                                              .toString());

                                          // controller.updateOrderStatus(
                                          //     context,
                                          //     "dropped_off",
                                          //     controller.foodOrderData.value!.id
                                          //         .toString(),
                                          //     "food",
                                          //     paymentMode: controller
                                          //         .foodOrderData
                                          //         .value!
                                          //         .payment!
                                          //         .paymentMode!,
                                          //     foodOrderData: controller
                                          //         .foodOrderData.value);
                                        },
                                        isDropOff: controller.foodOrderData
                                                        .value!.status ==
                                                    'dropped_off' ||
                                                controller.foodOrderData.value!
                                                        .status ==
                                                    'picked_up'
                                            ? true
                                            : false)),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      left: 0,
                      child: PrimaryAppBar(
                        isImage: false,
                        title: 'new_order'.tr,
                        isPrefix: true,
                      ),
                    ),
                  ],
                );
        }),
      ),
    );
  }
}
