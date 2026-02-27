import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/home/model/new_order_model.dart';

import 'custom_dotted_line.dart';

class OrderCard extends StatelessWidget {
  NewOrder? order;
  final VoidCallback onTap;
  final bool storeNameShow;
  final bool? isShowElevation;

  OrderCard(
      {super.key,
      required this.order,
      required this.onTap,
      this.storeNameShow = true,
      this.isShowElevation = false});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    // debugPrint('........................${order?.payment.driverAmount ?? ''}');
    return Padding(
      padding: isShowElevation == true
          ? const EdgeInsets.symmetric(horizontal: 0, vertical: 10)
          : EdgeInsets.zero,
      child: GestureDetector(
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
              : const BoxDecoration(),
          padding: EdgeInsets.all(
              storeNameShow == true ? AppDimensions.FONT_SIZE_16 : 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title row
              //   if (storeNameShow == true) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text:
                        "\$${order?.payment?.driverAmount?.toStringAsFixed(2) ?? '0.00'}",
                    size: AppDimensions.FONT_SIZE_26,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.displayMedium?.color,
                  ),
                  if (order?.vehicle?.logo != null)
                    AppCacheImageView(
                      imageUrl:
                          "${ApiConstant.imageBaseUrl}${order!.vehicle!.logo}",
                      width: 50,
                      height: 50,
                    ),
                ],
              ),
              vSizedBox(height: 8.0),
              //   ],

              /// Distance + item count row
              // Row(
              //   children: [
              //     SvgPicture.asset(
              //       AppImages.cart,
              //       width: 20,
              //       colorFilter:
              //           const ColorFilter.mode(AppColors.GRAY, BlendMode.srcIn),
              //     ),
              //     hSizedBox(width: 4.0),
              //     AppText(
              //         text: '${order?.qty ?? 0} items',
              //         size: AppDimensions.FONT_SIZE_14,
              //         color: Theme.of(context).textTheme.displayMedium?.color),
              //   ],
              // ),
              vSizedBox(height: 8.0),

              /// Address section with pickup & dropoff
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (storeNameShow == true) ...[
                        vSizedBox(height: screenHeight * 0.02),
                      ],
                      SvgPicture.asset(
                        AppImages.pickUp,
                        height: screenWidth * 0.06,
                        width: screenWidth * 0.06,
                        color: AppColors.GRAY,
                      ),
                      vSizedBox(height: screenHeight * 0.005),
                      DottedVerticalLine(height: screenHeight * 0.020),
                      vSizedBox(height: screenHeight * 0.005),
                      SvgPicture.asset(
                        AppImages.dropOff,
                        height: screenWidth * 0.06,
                        width: screenWidth * 0.06,
                        color: AppColors.PRIMARY_COLOR.withAlpha(100),
                      ),
                    ],
                  ),
                  hSizedBox(width: screenWidth * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (storeNameShow == true) ...[
                          vSizedBox(height: screenHeight * 0.023),
                        ],
                        AppText(
                          text: order?.pickupAddress ?? 'No pickup address',
                          size: screenWidth * 0.038,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          color:
                              Theme.of(context).textTheme.displayMedium?.color,
                        ),
                        if (storeNameShow == false) ...[
                          vSizedBox(height: screenHeight * 0.033),
                        ] else ...[
                          vSizedBox(height: screenHeight * 0.020),
                        ],
                        AppText(
                          text: order?.deliveryAddress ?? 'No delivery address',
                          size: screenWidth * 0.038,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          color:
                              Theme.of(context).textTheme.displayMedium?.color,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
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

class NewOrderCard extends StatelessWidget {
  final NewOrder order;
  final VoidCallback onTap;
  final bool storeNameShow;
  final bool? isShowElevation;
  final bool? isDetail;
  final bool? isMenifest;

  const NewOrderCard(
      {super.key,
      required this.order,
      required this.onTap,
      this.isDetail = false,
      this.storeNameShow = true,
      this.isMenifest = false,
      this.isShowElevation = false});

  String _formatDistance(double? distance) {
    debugPrint('...................distance....$distance');
    if (distance == null) return 'N/A';

    // Distance is already in miles, no conversion needed
    if (distance >= 1) {
      return '${distance.toStringAsFixed(1)} miles';
    } else {
      // Show in feet for distances less than 1 mile (1 mile = 5280 feet)
      double distanceInFeet = distance * 5280;
      return '${distanceInFeet.toStringAsFixed(0)} ft';
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: isShowElevation == true
          ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
          : EdgeInsets.zero,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Get.isDarkMode
                ? AppColors.DARK_PRIMARY_COLOR
                : AppColors.WHITE_COLOR,
            borderRadius: AppBorderRadius.BORDER_RADIUS_10,
            border: Border.all(
              color: Get.isDarkMode
                  ? Colors.grey.withOpacity(0.2)
                  : Colors.grey.withOpacity(0.1),
              width: 1,
            ),
            boxShadow: isShowElevation == true
                ? [
                    BoxShadow(
                      color: Get.isDarkMode
                          ? Colors.black.withOpacity(0.3)
                          : Colors.black.withOpacity(0.08),
                      spreadRadius: 0,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: Get.isDarkMode
                          ? Colors.black.withOpacity(0.1)
                          : Colors.black.withOpacity(0.04),
                      spreadRadius: 0,
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header with Vehicle Info and Status
              if (storeNameShow == true) ...[
                Row(
                  children: [
                    // Vehicle logo and name
                    if (order.vehicle?.logo != null) ...[
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: AppCacheImageView(
                          isProfile: false,
                          imageUrl:
                              ApiConstant.imageBaseUrl + order.vehicle!.logo!,
                          width: 32,
                          height: 32,
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],

                    // Vehicle name and order details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (order.vehicle?.name != null)
                            AppText(
                              text: order.vehicle!.name!,
                              size: screenWidth * 0.045,
                              fontWeight: FontWeight.w600,
                              color: Get.isDarkMode
                                  ? AppColors.WHITE_COLOR
                                  : AppColors.PRIMARY_COLOR,
                            ),
                          // const SizedBox(height: 2),
                          // Row(
                          //   children: [
                          //     AppText(
                          //       text: 'Order #${order.id ?? 'N/A'}',
                          //       size: screenWidth * 0.035,
                          //       fontWeight: FontWeight.w500,
                          //       color: Get.isDarkMode
                          //           ? AppColors.WHITE_COLOR.withOpacity(0.7)
                          //           : AppColors.BLACK.withOpacity(0.6),
                          //     ),
                          //     const SizedBox(width: 8),
                          //     Container(
                          //       padding: const EdgeInsets.symmetric(
                          //           horizontal: 6, vertical: 2),
                          //       decoration: BoxDecoration(
                          //         color: _getStatusColor(order.status)
                          //             .withOpacity(0.1),
                          //         borderRadius: BorderRadius.circular(4),
                          //       ),
                          //       child: AppText(
                          //         text:
                          //             order.status?.toUpperCase() ?? 'PENDING',
                          //         size: screenWidth * 0.03,
                          //         fontWeight: FontWeight.w600,
                          //         color: _getStatusColor(order.status),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ),

                    // Distance display
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.route,
                            size: 14,
                            color: AppColors.PRIMARY_COLOR,
                          ),
                          const SizedBox(width: 4),
                          AppText(
                            text: _formatDistance(order.distance),
                            size: screenWidth * 0.035,
                            fontWeight: FontWeight.w600,
                            color: AppColors.PRIMARY_COLOR,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],

              /// Order Details Row
              /// if()
              ///

              /// Address section with pickup & dropoff
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location indicators
                  Container(
                    width: 24,
                    child: Column(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppColors.PRIMARY_COLOR,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.PRIMARY_COLOR.withOpacity(0.3),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 2,
                          height: 80,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.PRIMARY_COLOR.withOpacity(0.8),
                                AppColors.PRIMARY_COLOR.withOpacity(0.8),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppColors.PRIMARY_COLOR,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.PRIMARY_COLOR.withOpacity(0.3),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Address details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pickup address
                        _buildAddressSection(
                          context,
                          title: 'Pickup Location',
                          address: order.pickupAddress ?? 'No pickup address',
                          phone: '',
                          screenWidth: screenWidth,
                          isPickup: true,
                        ),

                        const SizedBox(height: 14),

                        // Delivery address
                        _buildAddressSection(
                          context,
                          title: 'Delivery Location',
                          address:
                              order.deliveryAddress ?? 'No delivery address',
                          phone: '',
                          screenWidth: screenWidth,
                          isPickup: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              if (isDetail == true)
                Column(
                  children: [
                    // First Row - Quantity and Weight
                    Row(
                      children: [
                        _buildInfoCard(
                          context,
                          icon: Icons.inventory_2_outlined,
                          label: 'Quantity',
                          value: '${order.qty ?? 0}',
                          screenWidth: screenWidth,
                          isExpanded: true,
                        ),
                        const SizedBox(width: 12),
                        _buildInfoCard(
                          context,
                          icon: Icons.scale_outlined,
                          label: 'Weight',
                          value: '${order.weight ?? 0} lbs',
                          screenWidth: screenWidth,
                          isExpanded: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Second Row - Category (Full Width)
                    Row(
                      children: [
                        _buildInfoCard(
                          context,
                          icon: Icons.category_outlined,
                          label: 'Category',
                          value: order.categoryModel?.name.toString() ?? 'N/A',
                          screenWidth: screenWidth,
                          isExpanded: true,
                        ),
                      ],
                    ),
                  ],
                ),

              if (isDetail == true) const SizedBox(height: 16),
              if (isDetail == true)
                Column(
                  children: [
                    SizedBox(height: 12),

                    Row(
                      children: [
                        AppText(
                          text: 'Order Images (${order.images!.length})',
                          size: screenWidth * 0.038,
                          fontWeight: FontWeight.w600,
                          color: Get.isDarkMode
                              ? AppColors.WHITE_COLOR.withOpacity(0.9)
                              : AppColors.BLACK.withOpacity(0.8),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Images grid
                    GridView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: order.images!.length > 2 ? 3 : 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1,
                      ),
                      itemCount: order.images!.length,
                      itemBuilder: (context, index) {
                        final image = order.images![index];
                        return _buildImageTile(context, image, screenWidth);
                      },
                    ),
                  ],
                ),

              /// Price section
              if (order.total != null) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode
                        ? Colors.grey.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: 'Earning Amount',
                        size: screenWidth * 0.038,
                        fontWeight: FontWeight.w500,
                        color: Get.isDarkMode
                            ? AppColors.WHITE_COLOR.withOpacity(0.8)
                            : AppColors.BLACK.withOpacity(0.7),
                      ),
                      AppText(
                        text: isMenifest!
                            ? '\$${order.payment?.driverAmount?.toStringAsFixed(2)}'
                            : '\$${order.driverAmount?.toStringAsFixed(2)}',
                        size: screenWidth * 0.042,
                        fontWeight: FontWeight.bold,
                        color: AppColors.PRIMARY_COLOR,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageTile(
      BuildContext context, OrderImage image, double screenWidth) {
    return GestureDetector(
      onTap: () => _showImagePreview(context, image),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Get.isDarkMode
                ? Colors.grey.withOpacity(0.3)
                : Colors.grey.withOpacity(0.2),
          ),
          boxShadow: [
            // BoxShadow(
            //   color: Colors.black.withOpacity(0.1),
            //   blurRadius: 4,
            //   offset: const Offset(0, 2),
            // ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: image.image != null
              ? AppCacheImageView(
                  isProfile: false,
                  imageUrl: ApiConstant.imageBaseUrl + image.image!,
                  width: Get.width,
                  height: Get.height,

                  //       fit: BoxFit.cover,
                )
              : Container(
                  color: Get.isDarkMode
                      ? Colors.grey.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),
                  child: Icon(
                    Icons.image_not_supported,
                    color: Colors.grey,
                    size: 32,
                  ),
                ),
        ),
      ),
    );
  }

  void _showImagePreview(BuildContext context, OrderImage image) {
    if (image.image == null) return;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Stack(
            children: [
              Center(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.9,
                    maxHeight: MediaQuery.of(context).size.height * 0.7,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AppCacheImageView(
                      isProfile: false,
                      imageUrl: ApiConstant.imageBaseUrl + image.image!,
                      height: MediaQuery.of(context).size.height * 0.7,
                      width: MediaQuery.of(context).size.width * 0.9,
                      // fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required double screenWidth,
    bool isExpanded = false,
  }) {
    return Expanded(
      flex: isExpanded ? 1 : 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? Colors.grey.withOpacity(0.08)
              : Colors.grey.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Get.isDarkMode
                ? Colors.grey.withOpacity(0.15)
                : Colors.grey.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: AppColors.PRIMARY_COLOR,
            ),
            const SizedBox(height: 8),
            AppText(
              text: label,
              size: screenWidth * 0.028,
              fontWeight: FontWeight.w500,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR.withOpacity(0.6)
                  : AppColors.BLACK.withOpacity(0.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            AppText(
              text: value,
              size: screenWidth * 0.034,
              fontWeight: FontWeight.w700,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR
                  : AppColors.BLACK.withOpacity(0.9),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressSection(
    BuildContext context, {
    required String title,
    required String address,
    String? phone,
    required double screenWidth,
    required bool isPickup,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: title,
          size: screenWidth * 0.032,
          fontWeight: FontWeight.w600,
          color: isPickup ? AppColors.PRIMARY_COLOR : AppColors.PRIMARY_COLOR,
        ),
        const SizedBox(height: 4),
        AppText(
          text: address,
          size: screenWidth * 0.036,
          fontWeight: FontWeight.w500,
          color: Theme.of(context).textTheme.displayMedium?.color,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (phone != null) ...[
          const SizedBox(height: 2),
          // Row(
          //   children: [
          //     Icon(
          //       Icons.phone_outlined,
          //       size: 12,
          //       color: Get.isDarkMode
          //           ? AppColors.WHITE_COLOR.withOpacity(0.6)
          //           : AppColors.BLACK.withOpacity(0.5),
          //     ),
          //     const SizedBox(width: 4),
          //     AppText(
          //       text: phone,
          //       size: screenWidth * 0.032,
          //       fontWeight: FontWeight.w400,
          //       color: Get.isDarkMode
          //           ? AppColors.WHITE_COLOR.withOpacity(0.7)
          //           : AppColors.BLACK.withOpacity(0.6),
          //     ),
          //   ],
          // ),
        ],
      ],
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'assigned':
        return Colors.blue;
      case 'picked':
        return Colors.purple;
      case 'delivered':
        return Colors.green;
      case 'canceled':
        return Colors.red;
      case 'completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
