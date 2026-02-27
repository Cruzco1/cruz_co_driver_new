// import '../../../../utils/app_imports/app_imports.dart';
// import '../../../../utils/loader/app_loader.dart';

// class ForgotPassword extends StatefulWidget {
//   const ForgotPassword({Key? key}) : super(key: key);

//   @override
//   State<ForgotPassword> createState() => _ForgotPasswordState();
// }

// class _ForgotPasswordState extends State<ForgotPassword> {
//   final AuthController controller = Get.put(AuthController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: AppColors.WHITE_COLOR,
//         body: SafeArea(
//           child: Column(
//             children: [
//               PrimaryAppBar(
//                 isImage: false,
//                 isPrefix: true,
//                 title: 'lunchbox'.tr,
//                 prefixColor: AppColors.BLACK,
//                 appBarColor: AppColors.TRANSPARENT_COLOR,
//               ),
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Padding(
//                     padding: AppPaddings.horizontal,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         vSizedBox(height: 10),
//                         _buildPhoneInput(context),
//                         vSizedBox(height: 40),
//                         Obx(() {
//                           // Fixed: Check if either loading is true
//                           return (controller.isLoading.value ||
//                                   controller.otpLoading.value)
//                               ? customLoader(AppColors.PRIMARY_COLOR)
//                               : AppButton(
//                                   buttonHeight: 48,
//                                   buttonRadius:
//                                       AppBorderRadius.BORDER_RADIUS_30,
//                                   buttonWidth: Get.width,
//                                   buttonName: 'Next'.tr,
//                                   textSize: AppDimensions.FONT_SIZE_18,
//                                   buttonColor: AppColors.PRIMARY_COLOR,
//                                   textColor: AppColors.WHITE_COLOR,
//                                   onTap: () async {
//                                     await controller.checkUserExist(
//                                         isForgetPassword: true);
//                                   },
//                                 );
//                         }),
//                         vSizedBox(height: Get.height * 0.02),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ));
//   }

//   Widget _buildPhoneInput(BuildContext context) {
//     return Localizations.override(
//       context: context,
//       locale: const Locale('en', 'US'),
//       child: Container(
//         decoration: BoxDecoration(
//           color: AppColors.WHITE_COLOR,
//           border: Border.all(color: AppColors.GRAY),
//           borderRadius: AppBorderRadius.BORDER_RADIUS_05,
//         ),
//         padding: const EdgeInsets.only(left: 14.0),
//         child: InternationalPhoneNumberInput(
//           textStyle: TextStyle(color: AppColors.BLACK),
//           cursorColor: AppColors.PRIMARY_COLOR,
//           selectorTextStyle: const TextStyle(color: Colors.grey),
//           selectorConfig: const SelectorConfig(
//             selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
//           ),
//           initialValue: PhoneNumber(
//             isoCode: 'US',
//             phoneNumber: controller.enterPhoneController.text,
//           ),
//           onInputChanged: (PhoneNumber number) {
//             controller.setNumber = number.phoneNumber.toString();
//           },
//           onInputValidated: (bool isValid) {
//             debugPrint('Phone valid: $isValid');
//           },
//           ignoreBlank: false,
//           autoValidateMode: AutovalidateMode.disabled,
//           textFieldController: controller.enterPhoneController,
//           formatInput: true,
//           spaceBetweenSelectorAndTextField: 0,
//           keyboardType: const TextInputType.numberWithOptions(),
//           inputBorder: InputBorder.none,
//           inputDecoration: InputDecoration(
//             hintText: 'phone'.tr,
//             hintStyle: const TextStyle(color: Colors.grey),
//             filled: true,
//             fillColor: Colors.white,
//             border: InputBorder.none,
//             isDense: true,
//           ),
//           onSaved: (PhoneNumber number) {
//             debugPrint('Phone saved: $number');
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

import '../../../../../Utils/Loader/app_loader.dart';
import '../../../../../Utils/app_imports/app_imports.dart';
// import '../../../../utils/Widgets/primary_app_bar.dart';
import '../../controller/auth_controller.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({Key? key}) : super(key: key);

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final AuthController controller = Get.put(AuthController());
  // final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.WHITE_COLOR,
        body: SafeArea(
          child: Column(
            children: [
              PrimaryAppBar(
                appBarColor: AppColors.WHITE_COLOR,
                prefixColor: AppColors.BLACK,
              ),
              // PrimaryAppBarr(
              //   isImage: false,
              //   isPrefix: true,
              //   centerText: 'lunchbox'.tr,
              //   prefixColor: AppColors.BLACK,
              //   appBarColor: AppColors.TRANSPARENT_COLOR,
              // ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: AppPaddings.horizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        vSizedBox(height: Get.height * 0.1),
                        _buildEmailInput(context),
                        vSizedBox(height: Get.height * 0.05),
                        Obx(() {
                          return controller.isLoading.value
                              ? customLoader(AppColors.PRIMARY_COLOR)
                              : AppButton(
                                  buttonHeight: 48,
                                  buttonRadius:
                                      AppBorderRadius.BORDER_RADIUS_30,
                                  buttonWidth: Get.width,
                                  buttonName: 'Next'.tr,
                                  textSize: AppDimensions.FONT_SIZE_18,
                                  buttonColor: AppColors.PRIMARY_COLOR,
                                  textColor: AppColors.WHITE_COLOR,
                                  onTap: () {
                                    if (controller
                                        .emailController.text.isNotEmpty) {
                                          controller.sendOtpForget(controller.emailController.text);
                                      // controller.sendEmailOtpForForgotPassword(
                                      //     controller.emailController.text);
                                    } else {
                                      appToastView(title: 'Please enter email');
                                    }
                                  },
                                );
                        }),
                        vSizedBox(height: Get.height * 0.02),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildEmailInput(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.WHITE_COLOR,
        border: Border.all(color: AppColors.GRAY),
        borderRadius: AppBorderRadius.BORDER_RADIUS_05,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 4.0),
      child: TextField(
        controller: controller.emailController,
        keyboardType: TextInputType.emailAddress,
        style: TextStyle(color: AppColors.BLACK),
        cursorColor: AppColors.PRIMARY_COLOR,
        decoration: InputDecoration(
          hintText: 'Email',
          hintStyle: const TextStyle(color: Colors.grey),
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }
}