// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';
import '../../../utils/constants/app_constants.dart';
import '../../app_map/controller/google_map_controller.dart';
import '../../app_map/view/google_map_view.dart';
import '../../order_detail/controller/order_detail_controller.dart';
import '../../order_detail/widgets/pickUp_dropOff_widget.dart';
import '../../order_detail/widgets/scrollable_bottom_sheet.dart';
import '../model/driver_payments_model.dart';

// ignore: must_be_immutable
class ViewOrderDetail extends StatefulWidget {
  FoodOrder data;
  bool isHistory;
  ViewOrderDetail({Key? key, required this.data, this.isHistory = false})
      : super(key: key);

  @override
  State<ViewOrderDetail> createState() => _ViewOrderDetailState();
}

class _ViewOrderDetailState extends State<ViewOrderDetail> {
  // FoodOrder? foodOrderData;
  final controller = Get.put(OrderDetailController());
  var mapController = Get.put(MapController());

  @override
  void initState() {
    if (widget.data.status == 'accepted' || widget.data.status == 'pending') {
      mapController
          .drawPolyLine(
        context,
        destinationlang: double.parse(widget.data.restaurant.longitude),
        destinationLat: double.parse(widget.data.restaurant.latitude),
      )
          .then((value) {
        setState(() {});
      });
    } else {
      mapController
          .drawPolyLine(
        context,
        originLong: double.parse(widget.data.restaurant.longitude),
        originLat: double.parse(widget.data.restaurant.latitude),
        destinationlang: double.parse(widget.data.dLng),
        destinationLat: double.parse(widget.data.dLat),
      )
          .then((value) {
        setState(() {});
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Stack(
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
                            padding: EdgeInsets.only(top: Get.height * .13),
                            child: AppGoogleMap(
                              isPolyLine: true,
                              isMarkers: true,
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
                        child: foodDetailsWidget(
                          foodOrderData: widget.data,
                        )),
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
                title: widget.isHistory ? 'order_history'.tr : 'new_order'.tr,
                isPrefix: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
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
                ? AppColors.PRIMARY_COLOR
                : AppColors.RED_COLOR,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      vSizedBox(),
      pickupDropOffWidget(
        pickupTime: foodOrderData.orderedTime.toString(),
        pickUpAddress: foodOrderData.restaurant.address,
        dropOffAddress: foodOrderData.deliveryAddress,
        dropOffTime: foodOrderData.deliveredTime,
        senderNme: foodOrderData.restaurant.name,
        receiverName: foodOrderData.user.firstName,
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
            text: foodOrderData.orderDetails.length.toString(),
            size: AppDimensions.FONT_SIZE_14,
            fontWeight: FontWeight.w500,
          ),
          const Spacer(),
        ],
      ),
      for (int i = 0; i < foodOrderData.orderDetails.length; i++) ...{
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
                              "${foodOrderData.orderDetails[i].quantity.toString()}x",
                          size: 13),
                    ),
                  ),
                ),
                hSizedBox(width: Get.width * 0.02),
                Expanded(
                  child: AppText(
                    text: foodOrderData.orderDetails[i].name!.name!,
                    size: 14,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // const Spacer(),
                AppText(
                    text:
                        '${Setup.currencySymbol}${(double.parse(foodOrderData.orderDetails[i].quantity!) * double.parse(foodOrderData.orderDetails[i].price!)).toStringAsFixed(2)}',
                    size: 16,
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
          value:
              double.parse(foodOrderData.payment.subTotal).toStringAsFixed(2)),
      ChargesRow(
          title: 'Delivery_Fee'.tr,
          value: double.parse(foodOrderData.payment.deliveryCharges)
              .toStringAsFixed(2)),
      ChargesRow(
          title: 'Tax'.tr, value: foodOrderData.payment.tax.toStringAsFixed(2)),
      foodOrderData.payment.driverTip == '0'
          ? const SizedBox.shrink()
          : ChargesRow(
              title: 'Tip'.tr,
              value: double.parse(foodOrderData.payment.driverTip)
                  .toStringAsFixed(2)),
      ChargesRow(
          title: 'Service_Fee'.tr,
          value: foodOrderData.payment.service.toStringAsFixed(2)),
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
                '${Setup.currencySymbol}${double.parse(foodOrderData.payment.total).toStringAsFixed(2)}',
            size: AppDimensions.FONT_SIZE_18,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      vSizedBox(),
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

// ignore: must_be_immutable
class ChargesRow extends StatelessWidget {
  String title;
  String value;

  ChargesRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: Get.height * 0.01),
      child: Row(
        children: [
          AppText(
            text: title,
            textAlign: TextAlign.start,
            size: 16,
            color: AppColors.BLACK,
          ),
          hSizedBox(width: Get.width * 0.01),
          const Spacer(),
          AppText(
            text: '${Setup.currencySymbol}$value',
            textAlign: TextAlign.start,
            color: AppColors.BLACK,
            size: 16,
          ),
        ],
      ),
    );
  }
}
