// import 'package:dropper/Utils/Loader/app_loader.dart';
// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/payments/controller/driver_payments_controller.dart';
import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';
import '../../../utils/constants/app_constants.dart';
import '../../../utils/loader/app_loader.dart';
import '../controller/driver_payments_controller.dart';
import 'order_detail_view.dart';

class DriverEarningView extends StatelessWidget {
  final controller = Get.put(DriverPaymentsController());

  DriverEarningView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        left: false,
        right: true,
        child: Obx(() {
          return controller.isLoading.isTrue
              ? customLoader(AppColors.PRIMARY_COLOR)
              : Column(
                  children: [
                    PrimaryAppBar(
                      isImage: false,
                      title: 'Payments'.tr,
                      isPrefix: true,
                    ),
                    Expanded(
                        child: controller.orderDetail.isEmpty
                            ? Center(
                                child:
                                    Image.asset(AppImages.emptyPaymentViewPng))
                            : SingleChildScrollView(
                                child: Padding(
                                  padding: AppPaddings.defaultPadding,
                                  child: Column(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              AppBorderRadius.BORDER_RADIUS_10,
                                          color: AppColors.PRIMARY_COLOR
                                              .withOpacity(.2),
                                        ),
                                        child: Padding(
                                          padding: AppPaddings.defaultPadding,
                                          child: Row(
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  AppText(
                                                      text: "today_earning".tr,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                  vSizedBox(
                                                      height:
                                                          Get.height * 0.02),
                                                  AppText(
                                                      text:
                                                          "${Setup.currencySymbol}${controller.todaySum.toStringAsFixed(2)}",
                                                      color: AppColors
                                                          .PRIMARY_COLOR,
                                                      size: AppDimensions
                                                          .FONT_SIZE_20,
                                                      fontWeight:
                                                          FontWeight.w800),
                                                ],
                                              ),
                                              const Spacer(),
                                              SvgPicture.asset(
                                                AppImages.cards,
                                                height: Get.height * 0.1,
                                                width: Get.height * 0.1,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      vSizedBox(),
                                      Row(
                                        children: [
                                          AppText(
                                              text: "today_orders".tr,
                                              fontWeight: FontWeight.w500,
                                              size: AppDimensions.FONT_SIZE_18),
                                          AppText(
                                              text: " (${'Cash'.tr})"
                                                  .toLowerCase(),
                                              color: AppColors.GRAY,
                                              fontWeight: FontWeight.w500),
                                        ],
                                      ),
                                      vSizedBox(height: Get.height * 0.01),
                                      ListView.builder(
                                        physics: const BouncingScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount:
                                            controller.orderDetail.length,
                                        padding: EdgeInsets.zero,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 10,
                                            ),
                                            child: GestureDetector(
                                              onTap: () {
                                                Get.to(ViewOrderDetail(
                                                  data: controller
                                                      .orderDetail[index],
                                                  isHistory: true,
                                                ));
                                              },
                                              child: earningDetailWidget(
                                                name:
                                                    "${controller.orderDetail[index]!.user.firstName} ${controller.orderDetail[index]!.user.lastName}",
                                                orderNumber: controller
                                                    .orderDetail[index]!.id
                                                    .toString(),
                                                payment: double.parse(controller
                                                        .orderDetail[index]!
                                                        .payment
                                                        .total)
                                                    .toStringAsFixed(2),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                  ],
                );
        }),
      ),
    );
  }
}

Widget earningDetailWidget({
  String name = 'Elva Bennet',
  String orderNumber = 'Order # SE-93-TJG',
  String payment = '20.34',
}) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: AppBorderRadius.BORDER_RADIUS_10,
        color: AppColors.WHITE_COLOR,
        boxShadow: [
          BoxShadow(
              color: AppColors.GRAY.withOpacity(.1),
              spreadRadius: 3,
              blurRadius: 3)
        ]),
    child: Padding(
      padding: AppPaddings.defaultPadding,
      child: Row(
        children: [
          // CircleAvatar(
          //   backgroundColor: AppColors.LIGHT_GREY_COLOR,
          // ),
          // hSizedBox(width: Get.width * 0.02),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                  text: name,
                  size: AppDimensions.FONT_SIZE_16,
                  fontWeight: FontWeight.w500),
              AppText(
                  text: "${'Order'.tr} #$orderNumber",
                  size: AppDimensions.FONT_SIZE_14,
                  fontWeight: FontWeight.w500),
            ],
          ),
          const Spacer(),
          AppText(
              text: "${Setup.currencySymbol}$payment",
              size: AppDimensions.FONT_SIZE_16,
              fontWeight: FontWeight.w600),
        ],
      ),
    ),
  );
}
