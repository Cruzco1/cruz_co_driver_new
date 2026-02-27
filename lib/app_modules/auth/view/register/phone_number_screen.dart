import 'package:dropper/app_modules/auth/view/otp_screen/otp_screen.dart' show dividerWidget;
import 'package:dropper/utils/Enums/enums.dart';

import '../../../../utils/app_imports/app_imports.dart';
import '../../../../utils/loader/app_loader.dart';
class PhoneNumberScreen extends StatelessWidget {
   PhoneNumberScreen({super.key});
  AuthController authController = Get.find();

  String initialCountry = 'US';

  PhoneNumber number = PhoneNumber(isoCode: 'US');

  String? countryCode;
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
                      text: "lets_verify_your_num".tr,
                      fontWeight: FontWeight.w600,
                      size: AppDimensions.FONT_SIZE_18,
                      softWrap: true,
                    ),
                    vSizedBox(height: 10),

                    vSizedBox(),
                    AppText(
                      text: "phoneNumber".tr,
                      fontWeight: FontWeight.w500,
                      size: AppDimensions.FONT_SIZE_16,
                    ),
                    vSizedBox(height: AppDimensions.FONT_SIZE_10),
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: AppColors.WHITE_COLOR,
                              border: Border.all(color:Colors.grey.withAlpha(80)),
                              borderRadius: AppBorderRadius.BORDER_RADIUS_05),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 14.0),
                            child: InternationalPhoneNumberInput(
                              textStyle: TextStyle(color: AppColors.BLACK),
                              cursorColor: AppColors.PRIMARY_COLOR,
                              onInputChanged: (PhoneNumber number) {
                                debugPrint(number.phoneNumber);
                                authController.setNumber =
                                    number.phoneNumber.toString();
                              },
                              onInputValidated: (bool value) {
                                debugPrint(value.toString());
                              },
                              selectorTextStyle: const TextStyle(
                                color: Colors.grey,
                              ),
                              selectorConfig: const SelectorConfig(
                                selectorType:
                                PhoneInputSelectorType.BOTTOM_SHEET,
                              ),
                              initialValue: number,
                              ignoreBlank: false,
                              autoValidateMode: AutovalidateMode.disabled,
                              // textFieldController:
                              //     authController.phoneNumberController,
                              formatInput: true,
                              spaceBetweenSelectorAndTextField: 0,
                              keyboardType:
                              const TextInputType.numberWithOptions(
                                  signed: true, decimal: true),
                              inputBorder: InputBorder.none,
                              inputDecoration: InputDecoration(
                                hintText: 'phoneNumber'.tr,
                                hintStyle: const TextStyle(
                                  color: Colors.grey,
                                ),
                                fillColor: Colors.white,
                                filled: true,
                                border: InputBorder.none,
                                isDense: true,
                              ),
                              onSaved: (PhoneNumber number) {
                                debugPrint('On Saved: $number');
                              },
                            ),
                          ),
                        ),
                        Positioned(
                            left: 95,
                            top: 10,
                            bottom: 10,
                            child: Container(
                              width: 1,
                              color: AppColors.GRAY.withAlpha(80),
                            )),
                      ],
                    ),


                    vSizedBox(height: Get.height * 0.05),
                    Obx(() => authController.otpLoading.isTrue
                        ? customLoader(AppColors.PRIMARY_COLOR)
                        : AppButton(
                      buttonWidth: Get.width,
                      buttonName: "verify".tr,
                      buttonColor: AppColors.PRIMARY_COLOR,
                      textColor: AppColors.WHITE_COLOR,
                      onTap: () {
                        authController.sendOtpWithPhone();
                        // Get.toNamed(Routes.otpScreen, arguments: {
                        //   'email': authController.emailController.text.toString(),
                        //   "route":OtpRoute.signupPhone.name
                        // });
                      },
                    )),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
