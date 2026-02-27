// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
// import 'package:dropper/app_modules/order_detail/widgets/pickUp_dropOff_widget.dart';
// import 'package:dropper/app_modules/order_detail/widgets/scrollable_bottom_sheet.dart';
//
// import '../../../Utils/Loader/app_loader.dart';
// import '../../../utils/AppSlider/swipe_button.dart';
// import '../../dashboard/view/job_pool/model/driver_job_pool_model.dart';
//
// final orderDetailController = Get.put(OrderDetailController());
//
// Widget orderDetailMinWidget({
//   VoidCallback? acceptOnTap,
//   bool isDelivery = false,
//   // JobPoolData? orderDetail,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       topBottomSheetLine(),
//       vSizedBox(),
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           AppText(
//             text: 'Order ${orderDetail!.id.toString()}',
//             size: AppDimensions.FONT_SIZE_14,
//             fontWeight: FontWeight.w500,
//           ),
//           isDelivery
//               ? AppText(
//                   text: 'Scheduled Delivery',
//                   color: AppColors.PRIMARY_COLOR,
//                   size: AppDimensions.FONT_SIZE_14,
//                   fontWeight: FontWeight.w500,
//                 )
//               : const SizedBox.shrink(),
//         ],
//       ),
//       vSizedBox(),
//       isDelivery
//           ? Column(
//               children: [
//                 AppText(
//                   text: 'Delivery Detail',
//                   size: AppDimensions.FONT_SIZE_16,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 vSizedBox(height: Get.height * 0.01),
//               ],
//             )
//           : const SizedBox.shrink(),
//       pickupDropOffWidget(
//           isName: true,
//           senderNme: orderDetail.senderName,
//           receiverName: orderDetail.receiverName,
//           pickUpAddress: orderDetail.pickupAddress,
//           dropOffAddress: orderDetail.dropoffAddress),
//       isDelivery
//           ? Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 vSizedBox(height: Get.height * 0.01),
//                 orderDetail.orderInstruction == null
//                     ? const SizedBox.shrink()
//                     : AppText(
//                         text: 'About Package',
//                         size: AppDimensions.FONT_SIZE_16,
//                         fontWeight: FontWeight.w500,
//                       ),
//                 orderDetail.orderInstruction == null
//                     ? const SizedBox.shrink()
//                     : vSizedBox(height: Get.height * 0.01),
//                 orderDetail.orderInstruction == null
//                     ? const SizedBox.shrink()
//                     : AppTextField(
//                         isEnabled: false,
//                         borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//                         maxLines: 2,
//                         hint: orderDetail.orderInstruction.toString()),
//                 vSizedBox(height: Get.height * 0.01),
//                 orderDetail.images.isEmpty
//                     ? const SizedBox.shrink()
//                     : Row(
//                         children: [
//                           for (int i = 0;
//                               i < orderDetail.images.length;
//                               i++) ...{
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(top: 8.0, right: 8),
//                               child: AppCacheImageView(
//                                 imageUrl: "${orderDetail.images[i]}",
//                                 width: Get.height * 0.07,
//                                 height: Get.height * 0.07,
//                               ),
//                             ),
//                           }
//                         ],
//                       ),
//               ],
//             )
//           : const SizedBox.shrink(),
//       vSizedBox(),
//       LinearProgressIndicator(
//         value: 0.9,
//         backgroundColor: AppColors.LIGHT_GREY_COLOR,
//         valueColor: AlwaysStoppedAnimation(AppColors.PRIMARY_COLOR),
//         minHeight: 3,
//       ),
//       vSizedBox(),
//       Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           AppText(
//             text: 'You Will Earn',
//             size: AppDimensions.FONT_SIZE_16,
//             fontWeight: FontWeight.w500,
//           ),
//           vSizedBox(height: Get.height * 0.01),
//           AppText(
//             text: '\$${orderDetail.total.toString()}.00',
//             size: AppDimensions.FONT_SIZE_24,
//             fontWeight: FontWeight.w700,
//           ),
//           vSizedBox(),
//           Obx(() {
//             return orderDetailController.isLoading.isTrue
//                 ? customLoader(AppColors.PRIMARY_COLOR)
//                 : AppButton(
//                     buttonWidth: Get.width,
//                     buttonName: "Accept Order",
//                     buttonColor: AppColors.PRIMARY_COLOR,
//                     textColor: AppColors.WHITE_COLOR,
//                     onTap: acceptOnTap!);
//           }),
//           vSizedBox(),
//           AppText(
//             text: 'Decline',
//             color: AppColors.RED_COLOR,
//             size: AppDimensions.FONT_SIZE_16,
//             fontWeight: FontWeight.w500,
//           ),
//         ],
//       )
//     ],
//   );
// }
//
// Widget pickupDropOffOrderDetailWidget(
//     {VoidCallback? onResArrived,
//     VoidCallback? arrived,
//     bool isDropOff = false,
//     bool isDelivery = false,
//     JobPoolData? orderDetail}) {
//   final controller = Get.put(OrderDetailController());
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       topBottomSheetLine(),
//       vSizedBox(),
//       Row(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   AppText(
//                     text: isDropOff ? "Drop Off " : 'Pick Up ',
//                     size: AppDimensions.FONT_SIZE_16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                   AppText(
//                     text: isDropOff
//                         ? orderDetail!.endTime == null
//                             ? ' '
//                             : '(${orderDetail.endTime.toString()})'
//                         : orderDetail!.startTime == null
//                             ? ' '
//                             : '(${orderDetail.startTime.toString()})',
//                     size: AppDimensions.FONT_SIZE_14,
//                     color: AppColors.BLACK.withOpacity(.6),
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ],
//               ),
//               AppText(
//                 text: isDropOff
//                     ? orderDetail!.receiverName.toString()
//                     : orderDetail!.senderName.toString(),
//                 size: AppDimensions.FONT_SIZE_14,
//                 color: AppColors.BLACK.withOpacity(.6),
//                 fontWeight: FontWeight.w400,
//               ),
//             ],
//           ),
//           const Spacer(),
//           Container(
//             decoration: BoxDecoration(
//               borderRadius: AppBorderRadius.BORDER_RADIUS_05,
//               color: AppColors.PRIMARY_COLOR,
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SvgPicture.asset(AppImages.message),
//             ),
//           ),
//           hSizedBox(width: Get.width * 0.02),
//           Container(
//             decoration: BoxDecoration(
//               borderRadius: AppBorderRadius.BORDER_RADIUS_05,
//               color: AppColors.PRIMARY_COLOR,
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SvgPicture.asset(AppImages.call),
//             ),
//           )
//         ],
//       ),
//       vSizedBox(height: Get.height * 0.01),
//       const Divider(),
//       vSizedBox(height: Get.height * 0.01),
//       AppText(
//         text: 'Address',
//         size: AppDimensions.FONT_SIZE_16,
//         fontWeight: FontWeight.w600,
//       ),
//       vSizedBox(),
//       Row(
//         children: [
//           SvgPicture.asset(
//             AppImages.shop,
//             color: AppColors.PRIMARY_COLOR,
//             height: Get.height * 0.025,
//           ),
//           hSizedBox(width: Get.width * 0.02),
//           Expanded(
//             child: AppText(
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               text: isDropOff
//                   ? orderDetail.dropoffAddress.toString()
//                   : orderDetail.pickupAddress.toString(),
//               size: AppDimensions.FONT_SIZE_14,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//       vSizedBox(),
//       Container(
//         decoration: BoxDecoration(
//             color: AppColors.GRAY.withOpacity(.2),
//             borderRadius: AppBorderRadius.BORDER_RADIUS_05),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               SvgPicture.asset(AppImages.arrowFwd),
//               hSizedBox(width: Get.width * 0.02),
//               AppText(
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 text: 'Directions',
//                 size: AppDimensions.FONT_SIZE_14,
//                 fontWeight: FontWeight.w600,
//               ),
//             ],
//           ),
//         ),
//       ),
//       isDelivery
//           ? const SizedBox.shrink()
//           : Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 vSizedBox(),
//                 AppText(
//                   text: 'Note from the Restaurant',
//                   size: AppDimensions.FONT_SIZE_16,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 vSizedBox(),
//                 Container(
//                   decoration: BoxDecoration(
//                       color: AppColors.GRAY.withOpacity(.2),
//                       borderRadius: AppBorderRadius.BORDER_RADIUS_05),
//                   child: Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: AppText(
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         text:
//                             'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua enim minim veniam... ',
//                         size: AppDimensions.FONT_SIZE_14,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.BLACK.withOpacity(.8)),
//                   ),
//                 ),
//                 vSizedBox(),
//                 Row(
//                   children: [
//                     SvgPicture.asset(
//                       AppImages.notes,
//                       color: AppColors.PRIMARY_COLOR,
//                       height: Get.height * 0.025,
//                     ),
//                     hSizedBox(width: Get.width * 0.02),
//                     AppText(
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       text: '6 Items',
//                       size: AppDimensions.FONT_SIZE_14,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     const Spacer(),
//                     Icon(
//                       Icons.arrow_drop_down_rounded,
//                       color: AppColors.PRIMARY_COLOR,
//                     )
//                   ],
//                 ),
//               ],
//             ),
//       vSizedBox(),
//       Obx(() {
//         return controller.isAccept.value == 2
//             ? controller.isLoading.isTrue
//                 ? customLoader(AppColors.PRIMARY_COLOR)
//                 : AppButton(
//                     buttonWidth: Get.width,
//                     buttonName: "Arrived",
//                     buttonColor: AppColors.PRIMARY_COLOR,
//                     textColor: AppColors.WHITE_COLOR,
//                     onTap: arrived!,
//                   )
//             :
//             // AppButton(
//             //             buttonWidth: Get.width,
//             //             buttonName: "Arrived At Restaurant",
//             //             buttonColor: AppColors.PRIMARY_COLOR,
//             //             textColor: AppColors.WHITE_COLOR,
//             //             onTap: onResArrived!,
//             //           );
//
//             LiteRollingSwitch(
//                 borderRadius: 5,
//                 value: false,
//                 textOff: "Arrived At Restaurant",
//                 textOn: 'Done',
//                 colorOn: AppColors.PRIMARY_COLOR,
//                 colorOff: AppColors.PRIMARY_COLOR,
//                 iconOn: Icons.check,
//                 iconOff: Icons.arrow_forward_outlined,
//                 textSize: 16.0,
//                 textOnColor: AppColors.WHITE_COLOR,
//                 width: Get.width * .9,
//                 onChanged: (bool state) {},
//                 onTap: onResArrived!,
//                 onDoubleTap: () {},
//                 onSwipe: () {},
//               );
//       })
//     ],
//   );
// }
