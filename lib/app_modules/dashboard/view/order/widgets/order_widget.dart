import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../../utils/constants/app_constants.dart';
import '../../../../order_detail/widgets/pickUp_dropOff_widget.dart';
import '../model/user_order_model.dart';

// ignore: must_be_immutable
class OrderWidget extends StatefulWidget {
  FoodOrder? foodOrderData;
  bool isFood;
  bool isHistory;

  VoidCallback? onTap;
  VoidCallback? onAcceptClick;
  VoidCallback? onRejectClick;

  OrderWidget({
    super.key,
    this.isFood = false,
    this.onTap,
    this.foodOrderData,
    this.onAcceptClick,
    this.onRejectClick,
    this.isHistory = false,
  });

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  @override
  Widget build(BuildContext context) {
    final foodOrderData = widget.foodOrderData;

    if (foodOrderData == null) {
      return const SizedBox
          .shrink(); // Return an empty widget if no data is provided
    }

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: AppPaddings.defaultPadding,
        width: Get.width,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppText(
                  text:
                      "${'Order'.tr} # ${foodOrderData.id?.toString() ?? 'N/A'}",
                  size: AppDimensions.FONT_SIZE_14,
                  color: Get.isDarkMode ? Colors.white : AppColors.BLACK,
                ),
                const Spacer(),
                AppText(
                  text:
                      "${Setup.currencySymbol}${double.parse(foodOrderData.payment!.total!).toStringAsFixed(2)}",
                  size: AppDimensions.FONT_SIZE_16,
                  fontWeight: FontWeight.w800,
                  color: Get.isDarkMode ? Colors.white : AppColors.BLACK,
                ),
              ],
            ),
            vSizedBox(),
            pickupDropOffWidget(
              isName: true,
              isTime: widget.isFood,
              senderNme: foodOrderData.restaurant?.name ?? 'N/A',
              pickUpAddress: foodOrderData.restaurant?.address ?? 'N/A',
              receiverName:
                  '${foodOrderData.user?.gender == 'Female' ? 'Ms.' : 'Mr.'} ${foodOrderData.user?.firstName ?? ''}',
              dropOffAddress: foodOrderData.deliveryAddress ?? 'N/A',
              pickupTime: foodOrderData.pickedupAt == null
                  ? ''
                  : DateFormat.jm().format(foodOrderData.pickedupAt!),
              dropOffTime: foodOrderData.status == 'completed' &&
                      foodOrderData.deliveredAt != null
                  ? DateFormat.jm().format(foodOrderData.deliveredAt!)
                  : '',
            ),
            vSizedBox(),
            widget.isHistory
                ? Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Get.isDarkMode
                          ? AppColors.DARK_BG_COLOR
                          : (foodOrderData.status == 'completed'
                              ? AppColors.GREEN_COLOR.withOpacity(.1)
                              : AppColors.PRIMARY_COLOR.withOpacity(.1)),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: AppText(
                      text: foodOrderData.status?.tr ?? 'N/A',
                      color: Get.isDarkMode
                          ? Colors.white
                          : (foodOrderData.status == 'completed'
                              ? AppColors.GREEN_COLOR
                              : AppColors.RED_COLOR),
                      size: AppDimensions.FONT_SIZE_14,
                    ),
                  )
                : const SizedBox.shrink(),
            widget.isHistory
                ? const SizedBox.shrink()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.PRIMARY_COLOR.withOpacity(.1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              foodOrderData.payment?.paymentMode
                                          ?.toLowerCase() ==
                                      'cash'
                                  ? AppImages.cash
                                  : AppImages.cards,
                              height: Get.height * .025,
                            ),
                            hSizedBox(width: Get.width * .012),
                            AppText(
                              text: foodOrderData.payment?.paymentMode
                                          ?.toLowerCase() ==
                                      'cash'
                                  ? 'Cash'.tr
                                  : 'Card',
                              color: Get.isDarkMode
                                  ? Colors.white
                                  : AppColors.BLACK,
                              size: AppDimensions.FONT_SIZE_14,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.PRIMARY_COLOR.withOpacity(.1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: AppText(
                          text: foodOrderData.status?.tr ?? 'N/A',
                          color: Get.isDarkMode
                              ? Colors.white
                              : AppColors.PRIMARY_COLOR,
                          size: AppDimensions.FONT_SIZE_14,
                        ),
                      ),
                    ],
                  )
          ],
        ),
      ),
    );
  }
}
