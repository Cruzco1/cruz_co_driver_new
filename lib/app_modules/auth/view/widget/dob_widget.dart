import 'package:intl/intl.dart';

import '../../../../../utils/app_imports/app_imports.dart';

dobWidget({
  BuildContext? context,
  VoidCallback? onTap,
  DateTime? date,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(10),
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.BORDER_RADIUS_05,
        border: Border.all(
          color: AppColors.GRAY.withAlpha(80),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppImages.calender,   colorFilter: ColorFilter.mode(
            AppColors.GRAY,
            BlendMode.srcIn,
          ),),
          hSizedBox(width: 10),
          AppText(
              text: date == null
                  ? 'add_dob'.tr
                  : DateFormat('MMM d, yyyy').format(date),
              color: date == null
                  ? AppColors.GRAY
                  : AppColors.GRAY,
              fontWeight: FontWeight.w500),
        ],
      ),
    ),
  );
}
