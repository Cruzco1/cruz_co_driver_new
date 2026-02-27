import '../../../../Utils/app_imports/app_imports.dart';

Widget helpTail(String icon, String title, String des,
    {bool isMaxLine = false}) {
  return Container(
    width: Get.width,
    decoration: BoxDecoration(
      color: Get.isDarkMode ? AppColors.DARK_BG_COLOR : AppColors.WHITE_COLOR,
      //     boxShadow: [
      //   BoxShadow(
      //       color: AppColors.GRAY.withOpacity(0.3),
      //       blurRadius: 6,
      //       spreadRadius: 0.1),
      // ]
    ),
    margin: EdgeInsets.symmetric(vertical: 8),
    padding: EdgeInsets.all(12),
    child: Row(
      children: [
        SvgPicture.asset(
          icon,
          height: Get.height * 0.05,
          colorFilter: ColorFilter.mode(
            Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.PRIMARY_COLOR,
            BlendMode.srcIn,
          ),
        ),
        SizedBox(
          width: Get.width * 0.04,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: Get.width * 0.65,
                child: AppText(
                    color: Get.isDarkMode
                        ? AppColors.WHITE_COLOR
                        : AppColors.BLACK,
                    text: title,
                    fontWeight: FontWeight.bold,
                    size: AppDimensions.FONT_SIZE_20)),
            SizedBox(
              height: 4,
            ),
            SizedBox(
              width: Get.width * 0.65,
              child: AppText(
                overflow:
                    isMaxLine ? TextOverflow.ellipsis : TextOverflow.visible,
                maxLines: isMaxLine ? 2 : 1,
                text: des,
                size: 16,
                color: Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.BLACK,
              ),
            ),
          ],
        ),
        Spacer(),
        Icon(
          Icons.arrow_forward_ios,
          color: Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.BLACK,
          size: 20,
        )
      ],
    ),
  );
}
