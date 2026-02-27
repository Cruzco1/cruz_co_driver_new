// import 'package:dropper/Utils/app_imports/app_imports.dart';
//
// import '../../app_modules/home/model/order_model.dart';
// import 'custom_dotted_line.dart';
//
// class OrderCard extends StatelessWidget {
//   final Order order;
//   final VoidCallback onTap;
//   final bool storeNameShow;
//   final bool? isShowElevation;
//   final randomTimes = [
//     '10:56 am',
//     '07:00 pm',
//     '8:15 am',
//     '12:56 pm',
//   ];
//   final random = Random();
//
//   OrderCard(
//       {super.key,
//       required this.order,
//       required this.onTap,
//       this.storeNameShow = true,
//       this.isShowElevation = false});
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final randomTime = randomTimes[random.nextInt(randomTimes.length)];
//     return Padding(
//       padding: isShowElevation == true
//           ? const EdgeInsets.symmetric(horizontal: 0, vertical: 10)
//           : EdgeInsets.zero,
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           decoration: (storeNameShow == true && isShowElevation == true)
//               ? BoxDecoration(
//                   color: Get.isDarkMode
//                       ? AppColors.DARK_PRIMARY_COLOR
//                       : AppColors.WHITE_COLOR,
//                   borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05), // soft shadow
//                       spreadRadius: 1,
//                       blurRadius: 6,
//                       offset: const Offset(0, 2), // vertical offset
//                     ),
//                   ],
//                 )
//               : isShowElevation == false
//                   ? BoxDecoration()
//                   : BoxDecoration(),
//           padding: EdgeInsets.all(
//               storeNameShow == true ? AppDimensions.FONT_SIZE_16 : 0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// Title row
//               if (storeNameShow == true) ...[
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     AppText(
//                       text: order.totalAmount,
//                       size: AppDimensions.FONT_SIZE_26,
//                       fontWeight: FontWeight.bold,
//                       color: Theme.of(context).textTheme.displayMedium?.color,
//                     ),
//                     Image.asset(
//                       AppImages.logoPng,
//                       width: 25,
//                       height: 25,
//                     ),
//                   ],                ),
//                 vSizedBox(height: 8.0),
//               ],
//
//               /// Distance + item count row
//               AppText(
//                 text: 'pickup_time'.tr,
//                 fontWeight: FontWeight.w500,
//                 size: AppDimensions.FONT_SIZE_18,
//                 color: Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.GRAY,
//               ),
//               AppText(
//                 text: randomTime,
//                 fontWeight: FontWeight.bold,
//                 size: AppDimensions.FONT_SIZE_20,
//                 color: Get.isDarkMode
//                     ? AppColors.WHITE_COLOR
//                     : AppColors.DARK_BG_COLOR,
//               ),
//               vSizedBox(
//                 height: 6.0
//               ),
//               AppText(
//                 text: 'Address',
//                 size: AppDimensions.FONT_SIZE_16,
//                 fontWeight: FontWeight.w600,
//               ),
//               // Row(
//               //   children: [
//               //     SvgPicture.asset(
//               //       AppImages.truck,
//               //       width: 20,
//               //       colorFilter:
//               //           const ColorFilter.mode(AppColors.GRAY, BlendMode.srcIn),
//               //     ),
//               //     const SizedBox(width: 4),
//               //     AppText(
//               //       text: 'Est. ${order.distance} mi',
//               //       size: AppDimensions.FONT_SIZE_14,
//               //       color: Theme.of(context).textTheme.displayMedium?.color,
//               //     ),
//               //     const SizedBox(width: 16),
//               //     SvgPicture.asset(
//               //       AppImages.cart,
//               //       width: 20,
//               //       colorFilter:
//               //           const ColorFilter.mode(AppColors.GRAY, BlendMode.srcIn),
//               //     ),
//               //     const SizedBox(width: 4),
//               //     AppText(
//               //         text: '${order.itemCount} items',
//               //         size: AppDimensions.FONT_SIZE_14,
//               //         color: Theme.of(context).textTheme.displayMedium?.color),
//               //   ],
//               // ),
//               // const SizedBox(height: 8),
//
//               /// Address section with pickup & dropoff
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       if (storeNameShow == true) ...[
//                         SizedBox(height: screenHeight * 0.02),
//                       ],
//                       SvgPicture.asset(
//                         AppImages.pickUp,
//                         height: screenWidth * 0.06,
//                         width: screenWidth * 0.06,
//                         color: AppColors.GRAY,
//                       ),
//                       SizedBox(height: screenHeight * 0.005),
//                       DottedVerticalLine(height: screenHeight * 0.020),
//                       SizedBox(height: screenHeight * 0.005),
//                       SvgPicture.asset(
//                         AppImages.dropOff,
//                         height: screenWidth * 0.06,
//                         width: screenWidth * 0.06,
//                         color: AppColors.PRIMARY_COLOR.withAlpha(100),
//                       ),
//                     ],
//                   ),
//                   SizedBox(width: screenWidth * 0.03),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         AppText(
//                           text: order.address,
//                           size: screenWidth * 0.038,
//                           overflow: TextOverflow.ellipsis,
//                           maxLines: 1,
//                           color:
//                               Theme.of(context).textTheme.displayMedium?.color,
//                         ),
//                         if (storeNameShow == false) ...[
//                           SizedBox(height: screenHeight * 0.033),
//                         ] else ...[
//                           SizedBox(height: screenHeight * 0.020),
//                         ],
//                         AppText(
//                           text: order.dropoffAddress.toString(),
//                           size: screenWidth * 0.038,
//                           overflow: TextOverflow.ellipsis,
//                           maxLines: 1,
//                           color:
//                               Theme.of(context).textTheme.displayMedium?.color,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class OrderModel {
//   final String totalAmount;
//   final String distance;
//   final int itemCount;
//   final String storeName;
//   final String address;
//   final String dropoffAddress;
//
//   OrderModel({
//     required this.totalAmount,
//     required this.distance,
//     required this.itemCount,
//     required this.storeName,
//     required this.address,
//     required this.dropoffAddress,
//   });
// }
