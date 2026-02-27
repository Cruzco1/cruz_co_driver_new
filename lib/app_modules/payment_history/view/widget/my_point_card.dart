import '../../../../utils/app_imports/app_imports.dart';

Widget myPointsCard({
  required BuildContext context,
  required String label,
  required String value,
  required String date,
  required String time,
  required VoidCallback onTap,
  Widget? trailing,
}) {
  return GestureDetector(
    onTap: onTap,

    child: grayContainer(
      radius: AppBorderRadius.BORDER_RADIUS_10,
      containerColor: AppColors.WHITE_COLOR,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                      text: value,
                      color: AppColors.BLACK,
                      size: AppDimensions.FONT_SIZE_17,
                      fontWeight: FontWeight.bold),
                  SizedBox(height: 5,),
                  AppText(
                      text: label,
                      color: AppColors.BLACK,
                      size: AppDimensions.FONT_SIZE_13,
                      fontWeight: FontWeight.bold),
                  Row(
                    children: [
                      AppText(
                          text: date,
                          color: AppColors.BLACK,
                          size: AppDimensions.FONT_SIZE_12,
                          fontWeight: FontWeight.w400),
                      Padding(
                        padding: const EdgeInsets.only(left: 4.0, right: 4),
                        child: Icon(
                          Icons.circle,
                          size: 4,
                          color: AppColors.GRAY,
                        ),
                      ),
                      AppText(
                          text: time,
                          color: AppColors.BLACK,
                          size: AppDimensions.FONT_SIZE_12,
                          fontWeight: FontWeight.w400),
                    ],
                  ),
                ],
              ),
            ),
            trailing ?? Container(),
            // CircleAvatar(
            //     backgroundColor: AppColors.BLACK,
            //     radius: AppDimensions.FONT_SIZE_12,
            //     child: Icon(Icons.edit_outlined,color: AppColors.WHITE_COLOR,size: 15,))
          ],
        ),
      ),
    ),
  );
}
Widget grayContainer({
  required Widget child,
  BorderRadius? radius,
  Color? containerColor,
  bool isPadding=true
}){

  return Container(
    margin:isPadding? AppPaddings.horizontal+EdgeInsets.only(top: Get.height*0.03):null,
    width: Get.width,
    decoration: BoxDecoration(
        color:containerColor ??AppColors.GRAY.withOpacity(0.15),
        borderRadius:radius?? AppBorderRadius.BORDER_RADIUS_20,
        boxShadow: containerColor!=AppColors.WHITE_COLOR ? null:[BoxShadow(
            color: AppColors.GRAY.withOpacity(.1),
            blurRadius: 5,
            offset:const Offset(2,2),
            spreadRadius: 2
        )]
    ),
    child: child,
  );


}

Widget backGroundImage({
  required Widget child,
  Color? color,
  double? opacity,
}) {
  return Container(
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
          color: color ?? AppColors.PRIMARY_COLOR,
          // image: DecorationImage(
          //     image: AssetImage(AppImages.transparent),
          //     fit: BoxFit.cover,
          //     opacity: opacity ?? 0.4)

      ),
      child: child);
}

Widget backButton(
    {Color? backgroundColor, Color? iconColor, VoidCallback? onTap}) {
  return Padding(
    padding: AppPaddings.defaultPadding,
    child: GestureDetector(
      onTap: onTap ??
              () {
            Get.back();
          },
      child: CircleAvatar(
          radius: 17,
          backgroundColor: backgroundColor ?? AppColors.WHITE_COLOR,
          child: Padding(
            padding: const EdgeInsets.only(left: 6.0),
            child: Icon(
              Icons.arrow_back_ios,
              color: iconColor ?? AppColors.BLACK,
              size: 16,
            ),
          )),
    ),
  );
}