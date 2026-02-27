// import '../../../../utils/app_imports/app_imports.dart';

// nameWidget({
//   String? text,
//   TextEditingController? controller,
//   double? width,
//   FontWeight fontWeight = FontWeight.w500,
//   double fontSize = 16,
//   String hint = '',
//   bool isEnabled = true,
//   bool isSuffix = true,
//   Widget suffixIcon = const SizedBox(),
//   TextInputType keyBoardType = TextInputType.text,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       AppText(
//         text: text!,
//         size: fontSize,
//         fontWeight: fontWeight,
//         softWrap: true,
//       ),
//       vSizedBox(height: 10),
//       SizedBox(
//         width: width,
//         child: AppTextField(
//           controller: controller!,
//           borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//           hint: hint,
//           isEnabled: isEnabled,
//           textInputType: keyBoardType,
//           isSuffix: isSuffix,
//           suffixIcon: suffixIcon,
//         ),
//       ),
//     ],
//   );
// }

// headingSubtitle({
//   String? text,
//   String? subText,
//   double? width,
//   FontWeight fontWeight = FontWeight.w500,
//   double fontSize = 16,
//   bool isSuffix = true,
//   Widget suffixIcon = const SizedBox(),
//   Function()? onTap,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       AppText(
//         text: text!,
//         size: fontSize,
//         fontWeight: fontWeight,
//         softWrap: true,
//       ),
//       vSizedBox(height: 10),
//       // SizedBox(
//       //   width: width,
//       //   child: Container(
//       //     height: 45,
//       //     width: Get.width,
//       //     padding: AppPaddings.horizontal,
//       //     decoration: BoxDecoration(
//       //       border: Border.all(color: AppColors.GRAY.withAlpha(80)),
//       //       borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//       //     ),
//       //     child: Row(
//       //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       //       children: [
//       //         AppText(
//       //           text: subText!,
//       //           color: AppColors.textColor,
//       //           size: AppDimensions.FONT_SIZE_14,
//       //         ),
//       //         isSuffix ? GestureDetector(
//       //           onTap: onTap,
//       //           child: suffixIcon) : SizedBox.shrink(),
//       //       ],
//       //     ),
//       //   ),

//       //   // AppTextField(
//       //   //   controller: controller!,
//       //   //   borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//       //   //   hint: hint,
//       //   //   isEnabled: isEnabled,
//       //   //   textInputType: keyBoardType,
//       //   //   isSuffix: isSuffix,
//       //   //   suffixIcon: suffixIcon,
//       //   // ),
//       // ),
//     ],
//   );
// }
import '../../../../utils/app_imports/app_imports.dart';

// Widget for editable fields with text input
nameWidget({
  String? text,
  TextEditingController? controller,
  double? width,
  FontWeight fontWeight = FontWeight.w500,
  double fontSize = 16,
  String hint = '',
  bool isEnabled = true,
  bool isSuffix = false,
  Widget suffixIcon = const SizedBox(),
  TextInputType keyBoardType = TextInputType.text,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: text!,
        size: fontSize,
        fontWeight: fontWeight,
        softWrap: true,
      ),
      vSizedBox(height: 10),
      SizedBox(
        width: width,
        child: AppTextField(
          controller: controller!,
          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
          hint: hint,
          isEnabled: isEnabled,
          textInputType: keyBoardType,
          isSuffix: isSuffix,
          suffixIcon: suffixIcon,
        ),
      ),
    ],
  );
}

// Widget for both display and editable fields
headingSubtitle({
  String? text,
  String? subText,
  TextEditingController? controller,
  double? width,
  FontWeight fontWeight = FontWeight.w500,
  double fontSize = 16,
  String hint = '',
  bool isEnabled = true,
  bool isSuffix = false,
  Widget suffixIcon = const SizedBox(),
  TextInputType keyBoardType = TextInputType.text,
  Function()? onTap,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: text!,
        size: fontSize,
        fontWeight: fontWeight,
        softWrap: true,
      ),
      vSizedBox(height: 10),
      SizedBox(
        width: width,
        child: AppTextField(
          controller: controller!,
          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
          hint: hint.isEmpty ? text : hint,
          //  isEnabled: isEnabled,
          textInputType: keyBoardType,
          isSuffix: isSuffix,
          suffixIcon: suffixIcon,
        ),
      ),
    ],
  );
}
