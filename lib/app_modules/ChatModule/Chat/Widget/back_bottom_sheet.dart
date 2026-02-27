import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/Fonts/AppDimensions.dart';
import '../../../../utils/Paddings/AppBorderRadius.dart';
import '../../../../utils/Themes/AppColors.dart';
import '../../../../utils/Widgets/AppButton.dart';
import '../../../../utils/Widgets/AppText.dart';

// ignore: must_be_immutable
class BackBottomSheet extends StatelessWidget {
  VoidCallback? yesTap;
  VoidCallback? noTap;
  String mainText;
  BackBottomSheet({
    super.key,
    this.mainText = 'Are you sure you want to Cut the Ongoing Call?',
    required this.yesTap,
    required this.noTap,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            color: AppColors.WHITE_COLOR,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30))),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: Get.height * .03,
              ),
              AppText(
                text: mainText,
                size: AppDimensions.FONT_SIZE_18,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: Get.height * .03,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AppButton(
                        buttonName: 'No',
                        buttonColor: AppColors.WHITE_COLOR,
                        textColor: AppColors.BLACK,
                        borderColor: AppColors.BLACK,

                        onTap: noTap ??
                            () {
                              Get.back();
                            }),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: AppButton(
                      buttonName: 'Yes',
                      buttonColor: AppColors.BLACK,
                      textColor: AppColors.WHITE_COLOR,

                      onTap: yesTap ?? () {},
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: Get.height * 0.04,
              ),
            ],
          ),
        ));
  }
}
