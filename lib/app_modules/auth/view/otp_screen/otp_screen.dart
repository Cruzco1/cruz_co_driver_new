import 'package:dropper/app_modules/auth/forgot_password/view/new_password.dart';
import 'package:dropper/app_modules/auth/model/auth_model.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/utils/Enums/enums.dart';
import 'package:pinput/pinput.dart';

import '../../../../utils/app_imports/app_imports.dart';
import '../../../../utils/loader/app_loader.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final focusNode = FocusNode();

  AuthController authController = Get.find();
  // final authController = AuthController.instance;
  String email = '';
  String route = '';
  // int otp = 0;
  @override
  void initState() {
    authController.pinController.text = '';
    email = Get.arguments['email'];
    route = Get.arguments['route'];

    // Set the email in the appropriate controller based on route
    if (email.isNotEmpty) {
      if (route == OtpRoute.updateEmail.name ||
          route == OtpRoute.signupEmail.name) {
        // For email OTP verification, set the email controller
        WidgetsBinding.instance.addPostFrameCallback((_) {
          authController.emailController.text = email;
          debugPrint('Email set in emailController: $email');
        });
      } else {
        // For phone OTP verification, set the phone controller
        WidgetsBinding.instance.addPostFrameCallback((_) {
          authController.enterPhoneController.text = email;
          debugPrint('Phone set in enterPhoneController: $email');
        });
      }
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = Color.fromRGBO(23, 171, 144, 1);
    const fillColor = Color.fromRGBO(243, 246, 249, 0);
    // const borderColor = Color.fromRGBO(23, 171, 144, 0.4);
    final defaultPinTheme = PinTheme(
      width: 50,
      height: 50,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Color.fromRGBO(30, 60, 87, 1),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.PRIMARY_COLOR),
      ),
    );
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              PrimaryAppBar(
                appBarColor: AppColors.WHITE_COLOR,
                isDivider: true,
                prefixColor: AppColors.BLACK,
              ),
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    vSizedBox(),
                    AppText(
                      text: 'optVerification'.tr,
                      size: AppDimensions.FONT_SIZE_18,
                      fontWeight: FontWeight.w600,
                    ),
                    vSizedBox(height: 10),
                    dividerWidget(
                        width: Get.width * 0.3,
                        lineColor: AppColors.PRIMARY_COLOR),
                    vSizedBox(),
                    AppText(
                      text: 'optSend'.tr + getAuthMethodFromRoute(route),
                      size: AppDimensions.FONT_SIZE_16,
                      color: AppColors.BLACK,
                      fontWeight: FontWeight.w500,
                      softWrap: true,
                    ),
                    AppText(
                      text: email,
                      color: AppColors.BLACK,
                      fontWeight: FontWeight.w600,
                    ),
                    vSizedBox(height: Get.height * 0.09),
                    Pinput(
                      length: 6,
                      controller: authController.pinController,
                      focusNode: focusNode,
                      defaultPinTheme: defaultPinTheme,
                      separatorBuilder: (index) => const SizedBox(width: 8),
                      hapticFeedbackType: HapticFeedbackType.lightImpact,
                      onCompleted: (pin) {
                        debugPrint('onCompleted: $pin');
                      },
                      onChanged: (value) {
                        debugPrint('onChanged: $value');
                      },
                      cursor: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 9),
                            width: 22,
                            height: 1,
                            color: focusedBorderColor,
                          ),
                        ],
                      ),
                      focusedPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: focusedBorderColor),
                        ),
                      ),
                      submittedPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          color: fillColor,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: focusedBorderColor),
                        ),
                      ),
                      errorPinTheme: defaultPinTheme.copyBorderWith(
                        border: Border.all(color: Colors.redAccent),
                      ),
                    ),
                    vSizedBox(height: Get.height * 0.09),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Obx(() => AppText(
                            text: authController.start.toString(),
                            fontWeight: FontWeight.w500,
                            color: AppColors.GRAY))
                      ],
                    ),
                    vSizedBox(height: Get.height * 0.09),
                    // Row(
                    //   children: [
                    //   //  AppText(text: 'doNotReceiveCode'.tr),
                    //     Obx(() => GestureDetector(
                    //           onTap: () {
                    //             // if (authController.start.value == 0) {
                    //             //   pinController.text = '';
                    //             //   // authController.sendOtp(send: isforgotPassword);
                    //             // } else {
                    //             //   debugPrint('otp in else');
                    //             // }
                    //           },
                    //           // child: AppText(
                    //           //   text: 'sendOTP'.tr,
                    //           //   underLine: TextDecoration.underline,
                    //           //   color: authController.start.value == 0
                    //           //       ? AppColors.PRIMARY_COLOR
                    //           //       : AppColors.GRAY,
                    //           // ),
                    //         )),
                    //     AppText(text: ' again'.tr),
                    //   ],
                    // ),
                    vSizedBox(height: Get.height * 0.05),
                    Obx(() => authController.isLoading.isTrue ||
                            authController.otpLoading.isTrue
                        ? customLoader(AppColors.PRIMARY_COLOR)
                        : AppButton(
                            buttonWidth: Get.width,
                            buttonName: "submit".tr,
                            buttonColor: AppColors.PRIMARY_COLOR,
                            textColor: AppColors.WHITE_COLOR,
                            // Replace your submit button onTap with this code:

                            onTap: () {
                              if (route == OtpRoute.signupEmail.name) {
                                authController.verifyEmailOtp();
                              } else if (route == OtpRoute.signupPhone.name) {
                                authController.verifyNumberOtp(true);
                              } else if (route ==
                                  OtpRoute.loginWithPhone.name) {
                                authController.verifyNumberOtp(false);
                              } else if (route == OtpRoute.updateEmail.name) {
                                authController.updateVerifyEmailOtp();
                              } else if (route == OtpRoute.updatePhone.name) {
                                authController.verifyNumberOtp("update");
                                debugPrint('Updating phone number with OTP');
                                debugPrint(
                                    'Token after Updating ${AuthService.instance.userToken}');
                              } else if (route ==
                                  OtpRoute.forgetPasswordEmail.name) {

                                    if(authController.pinController.text==authController.userOtp.value.toString())
                                    {
                                      Get.to(
                                        NewPasswordView()
                                      );
                                    }
                                // For email-based forgot password
                               //  authController.updateVerifyEmailOtp();
                                // authController
                                //     .verifyNumberOtp('forgetPasswordEmail');
                              } else if (route ==
                                  OtpRoute.forgetPasswordPhone.name) {
                                // For phone-based forgot password - THIS WAS MISSING!
                                authController
                                    .verifyNumberOtp('forgetPasswordPhone');
                                debugPrint(
                                    'Verifying OTP for forgot password via phone');
                              } else {
                                debugPrint('Unknown route: $route');
                                customSnackBar(title: 'Unknown route');
                              }
                            }
                            
                            
                            )),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getAuthMethodFromRoute(String route) {
    if (route == OtpRoute.signupEmail.name ||
        route == OtpRoute.loginWithEmail.name ||
        route == OtpRoute.forgetPasswordEmail.name) {
      return 'email'.tr;
    } else if (route == OtpRoute.signupPhone.name ||
        route == OtpRoute.loginWithPhone.name ||
        route == OtpRoute.forgetPasswordPhone.name) {
      return 'phoneNumber'.tr;
    }
    return 'unknown';
  }
}

dividerWidget({
  double width = 50.0,
  double height = 2.0,
  double borderRadius = 0.0,
  Color lineColor = Colors.black, // AppColors.PRIMARY_COLOR,
}) {
  return Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      color: lineColor.withAlpha(100),
    ),
  );
}
