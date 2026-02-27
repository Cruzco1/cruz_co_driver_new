// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
// import 'package:dropper/app_modules/order_detail/widgets/scrollable_bottom_sheet.dart';
// import 'package:dropper/data/data_sources/logged_in_user_data.dart';
import 'package:get/get.dart';

import '../../../../../Utils/Loader/app_loader.dart';
import '../../../../../data/data_sources/logged_in_user_data.dart';
import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../../utils/constants/app_constants.dart';
import '../../../../ChatModule/Chat/Screen/ChatScreen.dart';
import '../../../../order_detail/controller/order_detail_controller.dart';
import '../../../../order_detail/widgets/pickUp_dropOff_widget.dart';
import '../../../../order_detail/widgets/scrollable_bottom_sheet.dart';
import '../../../../payments/view/order_detail_view.dart';
import '../model/user_order_model.dart';

final orderDetailController = Get.put(OrderDetailController());

Widget foodOrderFlowMainWidget({
  VoidCallback? acceptOnTap,
  VoidCallback? cancelOnTap,
  VoidCallback? chatWithDriverTap,
  bool isDelivery = false,
  FoodOrder? foodOrderData,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const Spacer(),
          SizedBox(
            width: Get.width * 0.04,
          ),
          topBottomSheetLine(),
          const Spacer(),
          GestureDetector(
              onTap: chatWithDriverTap,
              child: Column(
                children: [
                  // AppText(
                  //     text: 'chat'.tr,
                  //     fontWeight: FontWeight.bold,
                  //     color: AppColors.PRIMARY_COLOR),
                  Container(
                    width: 35,
                    height: 1,
                    color: AppColors.PRIMARY_COLOR,
                  )
                ],
              )),
          // const Spacer(),
        ],
      ),
      vSizedBox(),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: '${'Order'.tr} # ${foodOrderData!.id.toString()}',
            size: AppDimensions.FONT_SIZE_14,
            fontWeight: FontWeight.w500,
          ),
          isDelivery
              ? AppText(
                  text: 'Scheduled Delivery',
                  color: AppColors.PRIMARY_COLOR,
                  size: AppDimensions.FONT_SIZE_14,
                  fontWeight: FontWeight.w500,
                )
              : const SizedBox.shrink(),
        ],
      ),
      vSizedBox(),
      isDelivery
          ? Column(
              children: [
                AppText(
                  text: 'Delivery Detail',
                  size: AppDimensions.FONT_SIZE_16,
                  fontWeight: FontWeight.w500,
                ),
                vSizedBox(height: Get.height * 0.01),
              ],
            )
          : const SizedBox.shrink(),
      pickupDropOffWidget(
          isName: true,
          senderNme: foodOrderData.restaurant!.name!,
          receiverName:
              '${foodOrderData.user!.gender == 'Female' ? 'Ms.' : 'Mr.'} ${foodOrderData.user!.firstName}',
          pickUpAddress: foodOrderData.restaurant!.address!,
          dropOffAddress: foodOrderData.deliveryAddress!),
      // vSizedBox(),
      // LinearProgressIndicator(
      //   value: 0.9,
      //   backgroundColor: AppColors.LIGHT_GREY_COLOR,
      //   valueColor: AlwaysStoppedAnimation(AppColors.PRIMARY_COLOR),
      //   minHeight: 3,
      // ),
      vSizedBox(),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // AppText(
          //   text: 'You Will Earn',
          //   size: AppDimensions.FONT_SIZE_16,
          //   fontWeight: FontWeight.w500,
          // ),
          // vSizedBox(height: Get.height * 0.01),
          // AppText(
          //   text:
          //       '\$${foodOrderData.payment!.driverEarning.toStringAsFixed(2)}',
          //   size: AppDimensions.FONT_SIZE_24,
          //   fontWeight: FontWeight.w700,
          // ),
          // vSizedBox(),
          Obx(() {
            return orderDetailController.isLoading.isTrue
                ? customLoader(AppColors.PRIMARY_COLOR)
                : AppButton(
                    buttonWidth: Get.width,
                    buttonName: "accept_order".tr,
                    buttonColor: AppColors.PRIMARY_COLOR,
                    textColor: AppColors.WHITE_COLOR,
                    onTap: acceptOnTap!);
          }),
          vSizedBox(),
          // InkWell(
          //   onTap: cancelOnTap,
          //   child: AppText(
          //     text: 'decline'.tr,
          //     color: AppColors.RED_COLOR,
          //     size: AppDimensions.FONT_SIZE_16,
          //     fontWeight: FontWeight.w500,
          //   ),
          // ),
        ],
      )
    ],
  );
}

Widget foodPickDropOffOrderFlowMainWidget({
  VoidCallback? onResArrived,
  VoidCallback? arrived,
  bool isDropOff = false,
  bool isReadyToPick = false,
  FoodOrder? foodOrderData,
}) {
  Get.put(OrderDetailController());
  return Column(
    // mainAxisSize: MainAxisSize.max,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Row(
      //   mainAxisAlignment: ,
      //   children: [
      topBottomSheetLine(),
      //   ],
      // ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          isReadyToPick
              ? Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: AppColors.PRIMARY_COLOR.withOpacity(.1),
                      borderRadius: BorderRadius.circular(5)),
                  child: AppText(
                      text: 'readyToPick'.tr,
                      color:
                          // widget.foodOrderData!.status == 'completed'
                          //     ?
                          AppColors.PRIMARY_COLOR,
                      //     :
                      // AppColors.BLACK,
                      size: AppDimensions.FONT_SIZE_14),
                )
              : const SizedBox.shrink(),
          // const Spacer(),
          // // SizedBox(
          // //   width: Get.width * 0.2,
          // // ),
          // const Spacer(),
          // GestureDetector(
          //     onTap: () {
          //       debugPrint(
          //           "image: ${UserData.instance.baseUrl}${foodOrderData!.user!.image}");
          //       Get.to(() => ChatScren(
          //             orderId: foodOrderData.id.toString(),
          //             myFcm: UserData.instance.userData!.driver.deviceToken,
          //             targetFcmToken: foodOrderData.user!.deviceToken!,
          //             currentid:
          //                 UserData.instance.userData!.driver.id.toString(),
          //             image:
          //                 "${ApiConstant.profileImageBaseUrl}${foodOrderData.user!.image}",
          //             name: foodOrderData.user!.firstName,
          //             receiverId: foodOrderData.userId.toString(),
          //             isChatDriver: false,
          //           ));
          //     },
          //     child: Column(
          //       children: [
          //         AppText(
          //             text: 'chat'.tr,
          //             fontWeight: FontWeight.bold,
          //             color: AppColors.PRIMARY_COLOR),
          //         Container(
          //           width: 35,
          //           height: 1,
          //           color: AppColors.PRIMARY_COLOR,
          //         )
          //       ],
          //     )),
        ],
      ),
      vSizedBox(),
      Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppText(
                    text: isDropOff ? "drop_off".tr : 'picked_up'.tr,
                    size: AppDimensions.FONT_SIZE_16,
                    fontWeight: FontWeight.w600,
                  ),
                  // AppText(
                  //   text: isDropOff
                  //       ? foodOrderData!.endTime == null
                  //           ? ' '
                  //           : '(${foodOrderData.endTime.toString()})'
                  //       : foodOrderData!.startTime == null
                  //           ? ' '
                  //           : '(${foodOrderData.startTime.toString()})',
                  //   size: AppDimensions.FONT_SIZE_14,
                  //   color: AppColors.BLACK.withOpacity(.6),
                  //   fontWeight: FontWeight.w400,
                  // ),
                ],
              ),
              AppText(
                text: isDropOff
                    ? '${foodOrderData!.user!.gender == 'Female' ? 'Ms.' : 'Mr.'} ${foodOrderData.user!.firstName}'
                    : foodOrderData!.restaurant!.name!,
                size: AppDimensions.FONT_SIZE_14,
                color: AppColors.BLACK.withOpacity(.6),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              orderDetailController.launchGoogleMaps(
                  lat: foodOrderData.restaurant!.latitude!,
                  lng: foodOrderData.restaurant!.longitude!);
            },
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.GRAY.withOpacity(.2),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_05),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(AppImages.arrowFwd),
                    hSizedBox(width: Get.width * 0.02),
                    AppText(
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      text: 'Directions'.tr,
                      size: AppDimensions.FONT_SIZE_14,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      vSizedBox(height: Get.height * 0.01),
      const Divider(),
      vSizedBox(height: Get.height * 0.01),
      AppText(
        text: 'Address'.tr,
        size: AppDimensions.FONT_SIZE_16,
        fontWeight: FontWeight.w600,
      ),
      vSizedBox(height: Get.height * 0.01),
      Row(
        children: [
          SvgPicture.asset(
            AppImages.shop,
            color: AppColors.PRIMARY_COLOR,
            height: Get.height * 0.025,
          ),
          hSizedBox(width: Get.width * 0.02),
          Expanded(
            child: AppText(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              text: isDropOff
                  ? foodOrderData.deliveryAddress.toString()
                  : foodOrderData.restaurant!.address.toString(),
              size: AppDimensions.FONT_SIZE_14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      vSizedBox(),

      isDropOff
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                vSizedBox(),
                foodOrderData.instructions == ''
                    ? const SizedBox.shrink()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // AppText(
                          //   text: 'cus_note'.tr,
                          //   size: AppDimensions.FONT_SIZE_16,
                          //   fontWeight: FontWeight.w600,
                          // ),
                          // vSizedBox(height: Get.height * 0.01),
                          // Container(
                          //   decoration: BoxDecoration(
                          //       color: AppColors.GRAY.withOpacity(.2),
                          //       borderRadius: AppBorderRadius.BORDER_RADIUS_05),
                          //   child: Padding(
                          //     padding: const EdgeInsets.all(8),
                          //     child: AppText(
                          //         maxLines: 2,
                          //         overflow: TextOverflow.ellipsis,
                          //         text: foodOrderData.instructions.toString(),
                          //         size: AppDimensions.FONT_SIZE_14,
                          //         fontWeight: FontWeight.w400,
                          //         color: AppColors.BLACK.withOpacity(.8)),
                          //   ),
                          // ),
                          // vSizedBox(height: Get.height * 0.01),
                          // vSizedBox(),
                        ],
                      ),
                vSizedBox(height: 4),
                foodOrderData.extraInstructions == 'true'
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 6),
                            height: 10,
                            width: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.BLACK,
                            ),
                          ),
                          hSizedBox(width: 8),
                          Container(
                              width: Get.width * 0.85,
                              child:
                                  AppText(text: 'no_contact_des'.tr, size: 14)),
                        ],
                      )
                    : const SizedBox.shrink(),
                // Row(
                //   children: [
                //     SvgPicture.asset(
                //       AppImages.notes,
                //       color: AppColors.PRIMARY_COLOR,
                //       height: Get.height * 0.025,
                //     ),
                //     hSizedBox(width: Get.width * 0.02),
                //     AppText(
                //       maxLines: 1,
                //       overflow: TextOverflow.ellipsis,
                //       text: foodOrderData.orderDetails.length.toString(),
                //       size: AppDimensions.FONT_SIZE_14,
                //       fontWeight: FontWeight.w500,
                //     ),
                //     const Spacer(),
                //     Icon(
                //       Icons.arrow_drop_down_rounded,
                //       color: AppColors.PRIMARY_COLOR,
                //     )
                //   ],
                // ),
              ],
            )
          : SizedBox.shrink(),

      vSizedBox(),
      // vSizedBox(),
      // Obx(() {
      //   return
      // isReadyToPick
      //     ? AppButton(
      //         buttonWidth: Get.width,
      //         buttonName: "readyToPick".tr,
      //         buttonColor: AppColors.PRIMARY_COLOR,
      //         textColor: AppColors.WHITE_COLOR,
      //         onTap: arrived!,
      //       ):
      //
      isDropOff
          ? AppButton(
              buttonWidth: Get.width,
              buttonName: "arrived".tr,
              buttonColor: AppColors.PRIMARY_COLOR,
              textColor: AppColors.WHITE_COLOR,
              onTap: arrived!,
            )
          : AppButton(
              buttonWidth: Get.width,
              buttonName: "arived_rest".tr,
              buttonColor: AppColors.PRIMARY_COLOR,
              textColor: AppColors.WHITE_COLOR,
              onTap: onResArrived!,
            )

      // LiteRollingSwitch(
      //         borderRadius: 5,
      //         value: false,
      //         textOff: "Arrived At Restaurant",
      //         textOn: 'Done',
      //         colorOn: AppColors.PRIMARY_COLOR,
      //         colorOff: AppColors.PRIMARY_COLOR,
      //         iconOn: Icons.check,
      //         iconOff: Icons.arrow_forward_outlined,
      //         textSize: 16.0,
      //         textOnColor: AppColors.WHITE_COLOR,
      //         width: Get.width * .9,
      //         onChanged: (bool state) {},
      //         onTap: onResArrived!,
      //         onDoubleTap: () {},
      //         onSwipe: () {},
      //       ),
      // })
    ],
  );
}

Widget foodDetailsWidget({
  FoodOrder? foodOrderData,
}) {
  Get.put(OrderDetailController());
  return Column(
    children: [
      topBottomSheetLine(),
      vSizedBox(),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: '${'Order'.tr} # ${foodOrderData!.id}',
            size: AppDimensions.FONT_SIZE_16,
            fontWeight: FontWeight.w600,
          ),
          AppText(
            text: foodOrderData.status.toString().toString().tr,
            size: AppDimensions.FONT_SIZE_16,
            color: foodOrderData.status == 'completed'
                ? AppColors.GREEN_COLOR
                : AppColors.RED_COLOR,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      vSizedBox(),
      pickupDropOffWidget(
        pickupTime: foodOrderData.orderedTime.toString(),
        pickUpAddress: foodOrderData.restaurant!.address!,
        dropOffAddress: foodOrderData.deliveryAddress!,
        dropOffTime: foodOrderData.deliveredTime!,
        senderNme: foodOrderData.restaurant!.name!,
        receiverName:
            '${foodOrderData.user!.gender == 'Female' ? 'Ms.' : 'Mr.'}  ${foodOrderData.user!.firstName}',
        isName: true,
      ),
      vSizedBox(),
      Row(
        children: [
          SvgPicture.asset(
            AppImages.notes,
            color: AppColors.PRIMARY_COLOR,
            height: Get.height * 0.025,
          ),
          hSizedBox(width: Get.width * 0.02),
          AppText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text: foodOrderData.orderDetails!.length.toString(),
            size: AppDimensions.FONT_SIZE_14,
            fontWeight: FontWeight.w500,
          ),
          const Spacer(),
        ],
      ),
      for (int i = 0; i < foodOrderData.orderDetails!.length; i++) ...{
        Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: AppBorderRadius.BORDER_RADIUS_05,
                      color: AppColors.GRAY.withOpacity(.2),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: AppText(
                          text:
                              "${foodOrderData.orderDetails![i].quantity.toString()}x",
                          size: 13),
                    ),
                  ),
                ),
                hSizedBox(width: Get.width * 0.02),
                foodOrderData.orderDetails![i].name == null
                    ? const SizedBox.shrink()
                    : Expanded(
                        // width: Get.width * .85,
                        child: AppText(
                            text: foodOrderData.orderDetails![i].name!.name!,
                            size: 16,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w600),
                      ),
                AppText(
                    text:
                        '${Setup.currencySymbol}${(double.parse(foodOrderData.orderDetails![i].price!) * int.parse(foodOrderData.orderDetails![i].quantity!)).toStringAsFixed(2)}',
                    size: 16,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.w600),
              ],
            ))
      },
      vSizedBox(),
      Row(
        children: [
          AppText(
            text: 'order_summery'.tr,
            size: 18,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
      vSizedBox(),
      ChargesRow(
          title: 'Subtotal'.tr,
          value: double.parse(foodOrderData.payment!.subTotal!)
              .toStringAsFixed(2)),
      ChargesRow(
          title: 'Delivery_Fee'.tr,
          value: double.parse(foodOrderData.payment!.deliveryCharges!)
              .toStringAsFixed(2)),
      // ChargesRow(
      //     title: 'Tax'.tr,
      //     value: double.parse(foodOrderData.payment!.tax!).toStringAsFixed(2)),
      // foodOrderData.payment!.driverTip == "0"
      //     ? const SizedBox.shrink()
      //     : ChargesRow(
      //         title: 'Tip'.tr,
      //         value: double.parse(foodOrderData.payment!.driverTip!)
      //             .toStringAsFixed(2)),
      // ChargesRow(
      //     title: 'Service_Fee'.tr,
      //     value:
      //         double.parse(foodOrderData.payment!.service!).toStringAsFixed(2)),
      vSizedBox(height: Get.height * .01),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: 'Total'.tr,
            size: AppDimensions.FONT_SIZE_18,
            fontWeight: FontWeight.w600,
          ),
          AppText(
            text:
                '${Setup.currencySymbol}${double.parse(foodOrderData.payment!.total!).toStringAsFixed(2)}',
            size: AppDimensions.FONT_SIZE_18,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      vSizedBox(height: Get.height * .01),
      AppButton(
          buttonWidth: Get.width,
          buttonName: "go_back".tr,
          buttonColor: AppColors.PRIMARY_COLOR,
          textColor: AppColors.WHITE_COLOR,
          onTap: () {
            Get.back();
          }),
      vSizedBox(),
    ],
  );
}
