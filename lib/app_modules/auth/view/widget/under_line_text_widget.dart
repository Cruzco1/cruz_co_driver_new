

import 'package:dropper/app_modules/auth/view/otp_screen/otp_screen.dart';

import '../../../../utils/app_imports/app_imports.dart';

underLineTextWidget({String? text, double? lineLength}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // vSizedBox(height: Get.height * 0.04),
      AppText(
        text: text!,
        size: AppDimensions.FONT_SIZE_20,
        // color: AppColors.PRIMARY_COLOR,
        fontWeight: FontWeight.w600,
      ),
      vSizedBox(height: Get.height * 0.015),
      dividerWidget(width: lineLength!, lineColor: AppColors.PRIMARY_COLOR),
    ],
  );
}
