// // import 'package:dropper/app_modules/auth/forgot_password/view/forget_password_num.dart';
// // import 'package:dropper/app_modules/auth/forgot_password/view/new_password.dart';

// import '../../../../utils/app_imports/app_imports.dart';
// import '../../../../utils/loader/app_loader.dart';
// // import '../../forgot_password/view/forget_password_search_number.dart';
// // import '../../forgot_password/view/forgot_password_view.dart';
// import '../forget_password/forget_password.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   // AuthController authController = Get.put(AuthController());
//   AuthController authController = Get.find();
//   // final socialAuthController = SocialAuthController.instance;

//   String initialCountry = 'US';

//   PhoneNumber number = PhoneNumber(isoCode: 'US');

//   String? countryCode;
//   @override
//   void initState() {
//     // Future.delayed(Duration.zero,(){authController.emptyAllTextController();});

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           PrimaryAppBar(
//             appBarColor: AppColors.WHITE_COLOR,
//             isDivider: true,
//             prefixColor: AppColors.BLACK,
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: AppPaddings.horizontal,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     vSizedBox(height: AppDimensions.FONT_SIZE_10),
//                     AppText(
//                       text: "welcome_back_login".tr,
//                       fontWeight: FontWeight.w600,
//                       size: AppDimensions.FONT_SIZE_18,
//                     ),
//                     vSizedBox(),
//                     AppText(
//                       text: "phoneNumber".tr,
//                       fontWeight: FontWeight.w500,
//                       size: AppDimensions.FONT_SIZE_16,
//                     ),
//                     vSizedBox(height: AppDimensions.FONT_SIZE_10),
//                     Stack(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                               color: AppColors.WHITE_COLOR,
//                               border:
//                                   Border.all(color: Colors.grey.withAlpha(80)),
//                               borderRadius: AppBorderRadius.BORDER_RADIUS_05),
//                           child: Padding(
//                             padding: const EdgeInsets.only(left: 14.0),
//                             child: InternationalPhoneNumberInput(
                              
//                               textStyle: TextStyle(color: AppColors.BLACK),
//                               cursorColor: AppColors.PRIMARY_COLOR,
//                               onInputChanged: (PhoneNumber number) {
//                                 debugPrint(number.phoneNumber);
//                                 authController.setNumber =
//                                     number.phoneNumber.toString();
//                               },
//                               onInputValidated: (bool value) {
//                                 debugPrint(value.toString());
//                               },
//                               selectorTextStyle: const TextStyle(
//                                 color: Colors.grey,
//                               ),
//                               selectorConfig: const SelectorConfig(
//                                 selectorType:
//                                     PhoneInputSelectorType.BOTTOM_SHEET,
//                               ),
//                               initialValue: number,
//                               ignoreBlank: false,
//                               autoValidateMode: AutovalidateMode.disabled,
//                               // textFieldController:
//                               //     authController.phoneNumberController,
//                               formatInput: true,
//                               spaceBetweenSelectorAndTextField: 0,
//                               keyboardType:
//                                   const TextInputType.numberWithOptions(
//                                       signed: true, decimal: true),
//                               inputBorder: InputBorder.none,
//                               inputDecoration: InputDecoration(
//                                 hintText: 'phoneNumber'.tr,
//                                 hintStyle: const TextStyle(
//                                   color: Colors.grey,
//                                 ),
//                                 fillColor: Colors.white,
//                                 filled: true,
//                                 border: InputBorder.none,
//                                 isDense: true,
//                               ),
//                               onSaved: (PhoneNumber number) {
//                                 debugPrint('On Saved: $number');
//                               },
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                             left: 95,
//                             top: 10,
//                             bottom: 10,
//                             child: Container(
//                               width: 1,
//                               color: AppColors.GRAY.withAlpha(80),
//                             )),
//                       ],
//                     ),
//                     // AppTextField(
//                     //   controller: authController.emailController,
//                     //   borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//                     //   // inputFormatters: const [],
//                     // ),
//                     vSizedBox(height: AppDimensions.FONT_SIZE_10),
//                     AppText(
//                       text: "password".tr,
//                       fontWeight: FontWeight.w500,
//                       size: AppDimensions.FONT_SIZE_16,
//                     ),
//                     vSizedBox(height: AppDimensions.FONT_SIZE_10),
//                     Obx(() => AppTextField(
//                           controller: authController.passwordController,
//                           borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//                           obscureText: authController.getShowPassword,
//                           suffixIcon: GestureDetector(
//                             onTap: () {
//                               authController.setShowPassword =
//                                   authController.getShowPassword == false
//                                       ? true
//                                       : false;
//                             },
//                             child: Icon(
//                               authController.getShowPassword == false
//                                   ? Icons.visibility
//                                   : Icons.visibility_off,
//                               color: AppColors.PRIMARY_COLOR,
//                             ),
//                           ),
//                         )),
//                     vSizedBox(height: AppDimensions.FONT_SIZE_10),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Get.to(ForgotPassword());
//                             // Get.to(() => SearchPassword(),
//                             //     transition: Transition.rightToLeft);
//                             // if (authController
//                             //     .emailController.text.isNotEmpty) {
//                             //   if (!GetUtils.isEmail(
//                             //       authController.emailController.text)) {
//                             //     customSnackBar(title: 'enterAValidEmail'.tr);
//                             //   } else {
//                             //     // Get.toNamed(Routes.forgotScreen);
//                             //   }
//                             // } else {
//                             //   customSnackBar(title: 'emailIsRequired'.tr);
//                             // }
//                           },
//                           child: AppText(
//                               text: "forgotPassword".tr,
//                               size: AppDimensions.FONT_SIZE_14,
//                               color: AppColors.PRIMARY_COLOR,
//                               underline: true,
//                               underLineColor: AppColors.PRIMARY_COLOR),
//                         )
//                       ],
//                     ),
//                     vSizedBox(height: Get.height * 0.05),
//                     Obx(() => authController.isLoading.isTrue ||
//                             authController.otpLoading.isTrue
//                         ? customLoader(AppColors.PRIMARY_COLOR)
//                         : AppButton(
//                             buttonWidth: Get.width,
//                             buttonName: "login".tr,
//                             buttonColor: AppColors.PRIMARY_COLOR,
//                             textColor: AppColors.WHITE_COLOR,
//                             onTap: () {
//                               authController.signInValidation();

//                               // Get.toNamed(Routes.otpScreen, arguments: {
//                               //   'email': authController.emailController.text.toString(),
//                               //   "route":OtpRoute.loginWithPhone.name
//                               // });
//                             },
//                           )),
//                     vSizedBox(height: Get.height * 0.05),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         AppText(
//                           text: "or".tr,
//                         )
//                       ],
//                     ),
//                     vSizedBox(height: Get.height * 0.05),
//                     // socialRowWidget(socialAuthController: socialAuthController),
//                     vSizedBox(height: 20),
//                     alreadyHaveOrNotWidget(
//                       text: 'doesNotHaveAccount'.tr,
//                       authText: 'signup'.tr,
//                       onTap: () {
//                         Get.toNamed(Routes.signUpScreen);
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   loginFieldCheck() {
//     if (authController.emailController.text.isEmpty &&
//         authController.passwordController.text.isEmpty) {
//       customSnackBar(title: "allFieldsAreRequired".tr);
//     } else if (authController.emailController.text.isEmpty) {
//       customSnackBar(title: "emailIsRequired".tr);
//     } else if (authController.passwordController.text.isEmpty) {
//       customSnackBar(title: "passwordIsRequired".tr);
//     } else {
//       // authController.login();
//     }
//   }
// }
import 'package:dropper/app_modules/auth/forgot_password/view/forget_password_num.dart';
import 'package:dropper/app_modules/auth/forgot_password/view/new_password.dart';

import '../../../../utils/app_imports/app_imports.dart';
import '../../../../utils/loader/app_loader.dart';
import '../../forgot_password/view/forget_password_search_number.dart';
import '../../forgot_password/view/forgot_password_view.dart';
import '../forget_password/forget_password.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AuthController authController = Get.find();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(
            appBarColor: AppColors.WHITE_COLOR,
            isDivider: true,
            prefixColor: AppColors.BLACK,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: AppPaddings.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    vSizedBox(height: AppDimensions.FONT_SIZE_10),
                    AppText(
                      text: "welcome_back_login".tr,
                      fontWeight: FontWeight.w600,
                      size: AppDimensions.FONT_SIZE_18,
                    ),
                    vSizedBox(),
                    AppText(
                      text: "email".tr,
                      fontWeight: FontWeight.w500,
                      
                      size: AppDimensions.FONT_SIZE_16,
                    ),
                    vSizedBox(height: AppDimensions.FONT_SIZE_10),
                    AppTextField(
                      controller: authController.loginEmailControler,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                      // keyboardType: TextInputType.emailAddress,
                      // hintText: "email".tr,
                    ),
                    vSizedBox(height: AppDimensions.FONT_SIZE_10),
                    AppText(
                      text: "password".tr,
                      fontWeight: FontWeight.w500,
                      size: AppDimensions.FONT_SIZE_16,
                    ),
                    vSizedBox(height: AppDimensions.FONT_SIZE_10),
                    Obx(() => AppTextField(
                    //  isPrefix: true,
                      isSuffix: true,
                          controller: authController.passwordController,
                          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                          obscureText: authController.getShowPassword,
                          suffixIcon: GestureDetector(
                            onTap: () {
                              authController.setShowPassword =
                                  authController.getShowPassword == false
                                      ? true
                                      : false;
                            },
                            child: Icon(
                              authController.getShowPassword == false
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.PRIMARY_COLOR,
                            ),
                          ),
                        )),
                    vSizedBox(height: AppDimensions.FONT_SIZE_10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(ForgotPassword());
                          },
                          child: AppText(
                              text: "forgotPassword".tr,
                              size: AppDimensions.FONT_SIZE_14,
                              color: AppColors.PRIMARY_COLOR,
                              underline: true,
                              underLineColor: AppColors.PRIMARY_COLOR),
                        )
                      ],
                    ),
                    vSizedBox(height: Get.height * 0.05),
                    Obx(() => authController.isLoading.isTrue ||
                            authController.otpLoading.isTrue
                        ? customLoader(AppColors.PRIMARY_COLOR)
                        : AppButton(
                            buttonWidth: Get.width,
                            buttonName: "login".tr,
                            buttonColor: AppColors.PRIMARY_COLOR,
                            textColor: AppColors.WHITE_COLOR,
                            onTap: () {
                              authController.signInValidation();
                            },
                          )),
                    vSizedBox(height: Get.height * 0.05),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText(
                          text: "or".tr,
                        )
                      ],
                    ),
                    vSizedBox(height: Get.height * 0.05),
                    // socialRowWidget(socialAuthController: socialAuthController),
                    vSizedBox(height: 20),
                    alreadyHaveOrNotWidget(
                      text: 'doesNotHaveAccount'.tr,
                      authText: 'signup'.tr,
                      onTap: () {
                        Get.toNamed(Routes.signUpScreen);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // loginFieldCheck() {
  //   if (authController.emailController.text.isEmpty &&
  //       authController.passwordController.text.isEmpty) {
  //     customSnackBar(title: "allFieldsAreRequired".tr);
  //   } else if (authController.emailController.text.isEmpty) {
  //     customSnackBar(title: "emailIsRequired".tr);
  //   } else if (authController.passwordController.text.isEmpty) {
  //     customSnackBar(title: "passwordIsRequired".tr);
  //   } else {
  //     // authController.login();
  //   }
  // }
}
