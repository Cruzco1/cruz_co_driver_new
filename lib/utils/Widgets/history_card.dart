import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/home/model/new_order_model.dart';

import 'custom_dotted_line.dart';

class HistoryCard extends StatelessWidget {
  final NewOrder ride;
  final VoidCallback onTap;
  final bool storeNameShow;
  final bool? isShowElevation;
  final randomTimes = [
    '10:56 am',
    '07:00 pm',
    '8:15 am',
    '12:56 pm',
  ];
  final random = Random();

  HistoryCard({
    super.key,
    required this.ride,
    required this.onTap,
    this.storeNameShow = true,
    this.isShowElevation = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final randomTime = randomTimes[random.nextInt(randomTimes.length)];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: (storeNameShow == true && isShowElevation == true)
            ? BoxDecoration(
                color: Get.isDarkMode
                    ? AppColors.DARK_PRIMARY_COLOR
                    : AppColors.WHITE_COLOR,
                borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05), // soft shadow
                    spreadRadius: 1,
                    blurRadius: 6,
                    offset: const Offset(0, 2), // vertical offset
                  ),
                ],
              )
            : isShowElevation == false
                ? BoxDecoration()
                : BoxDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title row
            // if (storeNameShow == true) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: '\$${ride.payment?.driverAmount!.toStringAsFixed(2)}',
                  size: AppDimensions.FONT_SIZE_26,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.displayMedium?.color,
                ),
                // customImage(
                //   imageUrl: ApiConstant.imageBaseUrl + ride.vehicle!.logo!,
                //   width: 25.0,
                //   height: 25.0,
                // ),
              ],
            ),
            vSizedBox(height: 8.0),
            //    ],

            /// Distance + item count row

            vSizedBox(height: 6.0),

            Row(
              children: [
                // SvgPicture.asset(
                //   AppImages.truck,
                //   width: 20,
                //   colorFilter:
                //       const ColorFilter.mode(AppColors.GRAY, BlendMode.srcIn),
                // ),
                // const SizedBox(width: 4),
                // // AppText(
                //   text: 'Est. ${ride.d} mi',
                //   size: AppDimensions.FONT_SIZE_14,
                //   color: Theme.of(context).textTheme.displayMedium?.color,
                // ),
                //   const SizedBox(width: 16),
                AppCacheImageView(
                  imageUrl: ApiConstant.imageBaseUrl + ride.vehicle!.logo!,
                  height: 40,
                  width: 40,
                  // colorFilter:
                  //     const ColorFilter.mode(AppColors.GRAY, BlendMode.srcIn),
                ),
                const SizedBox(width: 10),
                AppText(
                    text: '${ride.vehicle!.name}',
                    size: AppDimensions.FONT_SIZE_14,
                    color: Theme.of(context).textTheme.displayMedium?.color),
              ],
            ),
            const SizedBox(height: 8),






            /// Address section with pickup & dropoff
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (storeNameShow == true) ...[
                      SizedBox(height: screenHeight * 0.02),
                    ],
                    SvgPicture.asset(
                      AppImages.pickUp,
                      height: screenWidth * 0.06,
                      width: screenWidth * 0.06,
                      color: AppColors.GRAY,
                    ),
                    SizedBox(height: screenHeight * 0.005),
                    DottedVerticalLine(height: screenHeight * 0.020),
                    SizedBox(height: screenHeight * 0.005),
                    SvgPicture.asset(
                      AppImages.dropOff,
                      height: screenWidth * 0.06,
                      width: screenWidth * 0.06,
                      color: AppColors.PRIMARY_COLOR.withAlpha(100),
                    ),
                  ],
                ),
                SizedBox(width: screenWidth * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: ride.pickupAddress.toString(),
                        size: screenWidth * 0.038,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        color: Theme.of(context).textTheme.displayMedium?.color,
                      ),
                      if (storeNameShow == false) ...[
                        SizedBox(height: screenHeight * 0.033),
                      ] else ...[
                        SizedBox(height: screenHeight * 0.020),
                      ],
                      AppText(
                        text: ride.deliveryAddress.toString(),
                        size: screenWidth * 0.038,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        color: Theme.of(context).textTheme.displayMedium?.color,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// class OrderModel {
//   final String totalAmount;
//   final String distance;
//   final int itemCount;
//   final String storeName;
//   final String address;
//   final String dropoffAddress;

//   OrderModel({
//     required this.totalAmount,
//     required this.distance,
//     required this.itemCount,
//     required this.storeName,
//     required this.address,
//     required this.dropoffAddress,
//   });
// }
