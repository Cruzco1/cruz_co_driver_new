import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/Themes/AppColors.dart';
import '../../../../utils/Widgets/AppText.dart';
import '../../../../utils/constants/app_images.dart';

Widget MessageTimeAndTick(
    String time, String status, String sender, String currentUser) {
  return Row(
    mainAxisAlignment:
        sender == currentUser ? MainAxisAlignment.end : MainAxisAlignment.start,
    children: [
      if (sender == currentUser) ...{
        AppText(
            text: time,
            color: sender == currentUser ? Colors.white : Colors.black,
            size: 8),
        SizedBox(
          width: Get.width * 0.02,
        ),
        if (status == 'received') ...{
          Image.asset(
            AppImages.doubleClick,
            color: AppColors.TH_GREY_COLOR,
            height: 24,
          ),
          /* Icon(
        Icons.check,
        size: 14,
        color: AppColors.grey,
      ),
      Icon(
        Icons.check,
        size: 14,
        color: AppColors.grey,
      )*/
        },
        if (status == 'read') ...{
          Image.asset(AppImages.doubleClick,
              color: AppColors.GREEN_COLOR, height: 24),

          /* Icon(
        Icons.check,
        size: 14,
        color: AppColors.green,
      ),
      Icon(
        Icons.check,
        size: 14,
        color: AppColors.green,
      )*/
        },
        if (status == 'send') ...{
          Icon(
            Icons.check,
            size: 14,
            color: AppColors.TH_GREY_COLOR,
          ),
        },
      },
      if (sender != currentUser) ...{
        AppText(
            text: time,
            color: sender != currentUser ? Colors.black : Colors.black,
            size: 8),
      }
    ],
  );
}
