import 'package:dropper/app_modules/auth/view/otp_screen/otp_screen.dart';
import 'package:dropper/utils/Enums/enums.dart';

import '../../../../utils/app_imports/app_imports.dart';
import '../../../../utils/loader/app_loader.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  AuthController authController = Get.find();

  String initialCountry = 'US';

  PhoneNumber number = PhoneNumber(isoCode: 'US');

  String? countryCode;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PrimaryAppBar(
            appBarColor: AppColors.WHITE_COLOR,
            isDivider: true,
            prefixColor: AppColors.BLACK,
          ),
          Expanded(
              flex: 1,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 20, bottom: 50, left: 12, right: 12),
                  // const EdgeInsets.symmetric(horizontal: 14, vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: "you_in_let_started".tr,
                        fontWeight: FontWeight.w700,
                        size: AppDimensions.FONT_SIZE_20,
                      ),
                      vSizedBox(height: 10),
                      dividerWidget(
                          width: Get.width * 0.6,
                          lineColor: AppColors.PRIMARY_COLOR),
                      vSizedBox(height: 10),
                      AppText(
                        text: "create_your_account".tr,
                        fontWeight: FontWeight.w600,
                        size: AppDimensions.FONT_SIZE_18,
                      ),
                      vSizedBox(),
                      AppText(
                        text: "emailAddress".tr,
                        fontWeight: FontWeight.w500,
                        size: AppDimensions.FONT_SIZE_16,

                        // fontFamily: 'Bariol',
                      ),
                      vSizedBox(height: AppDimensions.FONT_SIZE_10),
                      AppTextField(
                        controller: authController.emailController,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                      ),
                      vSizedBox(height: AppDimensions.FONT_SIZE_10),
                      AppText(
                        text: "password".tr,
                        fontWeight: FontWeight.w500,
                        size: AppDimensions.FONT_SIZE_16,
                      ),
                      vSizedBox(height: AppDimensions.FONT_SIZE_10),
                      Obx(() => AppTextField(
                            controller: authController.passwordController,
                            borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                            isSuffix: true,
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
                      AppText(
                        text: "confirmPassword".tr,
                        fontWeight: FontWeight.w500,
                        size: AppDimensions.FONT_SIZE_16,
                      ),
                      vSizedBox(height: AppDimensions.FONT_SIZE_10),
                      Obx(() => AppTextField(
                            controller: authController.confirmPassController,
                            borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                            isSuffix: true,
                            obscureText: authController.getShowConfirmPassword,
                            suffixIcon: GestureDetector(
                              onTap: () {
                                authController.setShowConfirmPassword =
                                    authController.getShowConfirmPassword ==
                                            false
                                        ? true
                                        : false;
                              },
                              child: Icon(
                                authController.getShowConfirmPassword == false
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: AppColors.PRIMARY_COLOR,
                              ),
                            ),
                          )),
                      vSizedBox(height: AppDimensions.FONT_SIZE_20),
                      Obx(() => authController.isLoading.isTrue
                          ? customLoader(AppColors.PRIMARY_COLOR)
                          : AppButton(
                              buttonWidth: Get.width,
                              buttonName: 'signup'.tr,
                              buttonColor: AppColors.PRIMARY_COLOR,
                              textColor: AppColors.WHITE_COLOR,
                              onTap: () {
                                authController.signUpValidation();
                                // Get.toNamed(Routes.otpScreen, arguments: {
                                //   'email': authController.emailController.text
                                //       .toString(),
                                //   "route": OtpRoute.signupEmail.name
                                // });
                              })),

                   //    AppButton(
                   //        buttonWidth: Get.width,
                   //        buttonName: 'signup'.tr,
                   //        buttonColor: AppColors.PRIMARY_COLOR,
                   //        textColor: AppColors.WHITE_COLOR,
                   //        onTap: () {
                   // authController.isLoading(false);
                   //        }),
                      vSizedBox(height: AppDimensions.FONT_SIZE_20),
                      alreadyHaveOrNotWidget(
                          text: "alreadyHaveAccount".tr,
                          authText: 'login'.tr,
                          onTap: () {
                            Get.toNamed(Routes.loginScreen);
                          }),
                    ],
                  ),
                ),
              ))
        ],
      ),
    );
  }
}
