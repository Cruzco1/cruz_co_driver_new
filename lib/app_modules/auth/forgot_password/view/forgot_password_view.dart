// import 'package:get/get.dart';

// import '../../../../../Utils/Loader/app_loader.dart';
// import '../../../../../Utils/app_imports/app_imports.dart';
// import '../../../../utils/app_imports/app_imports.dart';
// import '../../controller/auth_controller.dart';

// class ForgotPassword extends StatelessWidget {
//   final controller = Get.put(AuthController());

//   ForgotPassword({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.WHITE_COLOR,
//       body: Column(
//         children: [
//           PrimaryAppBar(
//             title: '',
//             isImage: false,
//             isPrefix: true,
//             prefixColor: AppColors.WHITE_COLOR,
//             appBarColor: AppColors.TRANSPARENT_COLOR,
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: AppPaddings.horizontal,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         vSizedBox(),
//                         AppText(
//                           color: AppColors.BLACK,
//                           text: 'enter_valid_email'.tr,
//                           size: 22,
//                           fontWeight: FontWeight.w600,
//                         ),
//                         vSizedBox(height: Get.height * 0.01),
//                         AppText(
//                             color: AppColors.BLACK,
//                             text: 'enter_valid_email_to_recover'.tr,
//                             size: 16,
//                             fontWeight: FontWeight.w400),
//                         vSizedBox(height: Get.height * 0.05),
//                         AppTextField(
//                           borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//                           hint: 'email'.tr,
//                           controller: controller.emailController,
//                         ),
//                         vSizedBox(height: Get.height * 0.05),
//                         Obx(() {
//                           return controller.isLoading.isTrue
//                               ? customLoader(AppColors.PRIMARY_COLOR)
//                               : AppButton(

//                                   buttonWidth: Get.width,
//                                   buttonName: 'Next'.tr,
//                                   textSize: AppDimensions.FONT_SIZE_18,
//                                   buttonColor: AppColors.PRIMARY_COLOR,
//                                   textColor: AppColors.WHITE_COLOR,
//                                   onTap: () {
//                                     if (controller.emailController.text
//                                         .trim()
//                                         .isEmpty) {
//                                       appToastView(title: 'email_required'.tr);
//                                       return;
//                                     } else if (!controller.emailController.text
//                                         .trim()
//                                         .isEmail) {
//                                       appToastView(
//                                           title: 'enter_valid_email'.tr);
//                                     } else {
//                                       // controller.checkEmail();
//                                     }
//                                   });
//                         }),
//                         SizedBox(
//                           height: Get.height * 0.02,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
