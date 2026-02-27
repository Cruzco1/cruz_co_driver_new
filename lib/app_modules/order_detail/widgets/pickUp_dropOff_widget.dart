import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';

pickupDropOffWidget({
  bool isName = false,
  bool isTime = false,
  String pickUpAddress = 'Schenectady, United States  United States ',
  String dropOffAddress = 'Schenectady, United States  United States ',
  String senderNme = 'Sender name',
  String receiverName = "Receiver name",
  String pickupTime = "3 min",
  String dropOffTime = "20 min",
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // hSizedBox(width: 10),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  decoration: BoxDecoration(
                    color: AppColors.PRIMARY_COLOR,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: Image.asset(
                      AppImages.shop,
                      height: 35,
                      width: 35,
                      //    color: AppColors.PRIMARY_COLOR,
                    ),
                  )),
              hSizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                      text: "Pickup".tr,
                      fontWeight: FontWeight.w600,
                      size: AppDimensions.FONT_SIZE_16),
                  isName
                      ? AppText(
                          text: senderNme,
                          fontWeight: FontWeight.w500,
                          size: AppDimensions.FONT_SIZE_16)
                      : const SizedBox.shrink(),
                  SizedBox(
                    width: Get.width * 0.5,
                    child: AppText(
                        maxLines: 1,
                        text: pickUpAddress,
                        size: AppDimensions.FONT_SIZE_14),
                  ),
                ],
              )
            ],
          ),
          vSizedBox(height: Get.height * 0.02),
          Row(
            children: [
              Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: AppColors.PRIMARY_COLOR),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(
                      AppImages.locationSvg,
                    ),
                  )),
              hSizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                      text: "drop_off".tr,
                      fontWeight: FontWeight.w600,
                      size: AppDimensions.FONT_SIZE_16),
                  isName
                      ? AppText(
                          text: receiverName,
                          fontWeight: FontWeight.w500,
                          size: AppDimensions.FONT_SIZE_16)
                      : const SizedBox.shrink(),
                  SizedBox(
                    width: Get.width * 0.5,
                    child: AppText(
                        maxLines: 1,
                        text: dropOffAddress,
                        size: AppDimensions.FONT_SIZE_14),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
      const Spacer(),
      isTime
          ? Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: Column(
                children: [
                  AppText(
                      text: pickupTime,
                      fontWeight: FontWeight.w600,
                      size: AppDimensions.FONT_SIZE_14),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    child: Container(
                      height: isName ? 85 : 65,
                    ),
                  ),
                  AppText(
                      text: dropOffTime,
                      fontWeight: FontWeight.w600,
                      size: AppDimensions.FONT_SIZE_14),
                ],
              ),
            )
          : const SizedBox.shrink(),
    ],
  );
}
