import 'package:get/get.dart';

import '../../../Utils/app_imports/app_imports.dart';

import '../../../utils/app_imports/app_imports.dart';

Widget pickImageWidget({
  VoidCallback? onCameraTap,
  VoidCallback? onGalleryTap,
}) {
  return SafeArea(
    top: false,
    child: Container(
      decoration: BoxDecoration(
        color: AppColors.WHITE_COLOR,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 20.0, bottom: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(
              text: 'please_choose_one'.tr,
              size: 20,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: Get.height * 0.04,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                GestureDetector(
                  onTap: onGalleryTap,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppImages.gallerySvg,
                        colorFilter: ColorFilter.mode(
                          AppColors.PRIMARY_COLOR,
                          BlendMode.srcIn,
                        ),
                        height: 40,
                      ),
                      AppText(
                          text: "gallery".tr,
                          size: 16,
                          fontWeight: FontWeight.w500),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: onCameraTap,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppImages.cameraSvg,
                        colorFilter: ColorFilter.mode(
                          AppColors.PRIMARY_COLOR,
                          BlendMode.srcIn,
                        ),
                        height: 40,
                      ),
                      AppText(
                          text: 'camera'.tr,
                          size: 16,
                          fontWeight: FontWeight.w500),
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
