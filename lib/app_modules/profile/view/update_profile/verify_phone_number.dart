import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyPhoneNumberScreen extends StatefulWidget {
  final String? phoneNumber;
  const VerifyPhoneNumberScreen({super.key, required this.phoneNumber});

  @override
  State<VerifyPhoneNumberScreen> createState() => _VerifyPhoneNumberScreenState();
}

class _VerifyPhoneNumberScreenState extends State<VerifyPhoneNumberScreen> {
  final auth = Get.find<AuthController>();
  final RxBool isPhoneValid = RxBool(false);
  final RxBool isLoading = RxBool(false);
  
  // Real-time phone number validation
  void validatePhone(String value) {
    if (value.isEmpty) {
      isPhoneValid.value = false;
      return;
    }
    isPhoneValid.value = RegExp(r'^\+?[1-9]\d{1,14}$').hasMatch(value);
  }
  
  @override
  void initState() {
    super.initState();
    // Set initial phone number if provided
    if (widget.phoneNumber != null && widget.phoneNumber!.isNotEmpty) {
      auth.enterPhoneController.text = widget.phoneNumber!;
      // Set the number in auth controller to ensure it's available for OTP sending
      auth.setNumber = widget.phoneNumber;
      debugPrint('Initial phone number set: ${widget.phoneNumber}');
    }
    // Initialize validation state
    validatePhone(auth.enterPhoneController.text);
  }
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: AppText(
          text: 'Verify Your Phone Number',
          size: AppDimensions.FONT_SIZE_20,
          fontWeight: FontWeight.w600,
          color: AppColors.WHITE_COLOR,
        ),
        backgroundColor: AppColors.PRIMARY_COLOR,
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppPaddings.horizontal * 1.5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                // Custom message
                AppText(
                  text: 'Please enter your phone number to receive a verification code.',
                  size: AppDimensions.FONT_SIZE_14,
                  color: AppColors.BLACK,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 4,
                ),
                SizedBox(
                  width: Get.width * 0.5,
                  child: Divider(
                    color: AppColors.PRIMARY_COLOR,
                    thickness: 2,
                    height: 32,
                  ),
                ),
                SizedBox(height: 8),
                // Editable phone number field
                AppTextField(
                  hint: "Phone Number",
                  controller: auth.enterPhoneController,
                  isEnabled: true,
                  borderRadius: BorderRadius.circular(12),
                  borderColor: AppColors.GRAY,
                  textInputType: TextInputType.phone,
                  isPrefix: true,
                  icon: Icon(
                    Icons.phone_outlined,
                    color: AppColors.GRAY,
                  ),
                  maxLines: 1,
                  onChanged: validatePhone,
                ),
                // Phone validation error message
                Obx(() => isPhoneValid.value || auth.enterPhoneController.text.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: AppText(
                          text: 'Please enter a valid phone number',
                          size: AppDimensions.FONT_SIZE_14,
                          color: Colors.redAccent,
                          textAlign: TextAlign.left,
                        ),
                      )),
                SizedBox(height: 32),
                // Verify button with animation
                AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  child: AppButton(
                    buttonName: 'Verify Phone Number',
                    buttonColor: isPhoneValid.value ? AppColors.PRIMARY_COLOR : AppColors.GRAY,
                    textColor: AppColors.WHITE_COLOR,
                    buttonHeight: 50,
                    buttonWidth: Get.width * 0.8,
                    textSize: AppDimensions.FONT_SIZE_16,
                    onTap: () {
                      if (!isPhoneValid.value) {
                        Get.snackbar(
                          'Error',
                          'Please enter a valid phone number',
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.red,
                          colorText: AppColors.WHITE_COLOR,
                        );
                        return;
                      }
                      
                      final phoneNumber = auth.enterPhoneController.text;
                      if (phoneNumber.isEmpty) {
                        Get.snackbar(
                          'Error',
                          'Please enter a phone number',
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.red,
                          colorText: AppColors.WHITE_COLOR,
                        );
                        return;
                      }
                      
                      isLoading.value = true;
                      
                      // Important: Set the number in AuthController before sending OTP
                      auth.setNumber = phoneNumber;
                      
                      debugPrint('Sending OTP to: $phoneNumber');
                      
                      // Call sendOtpWithPhone with a non-boolean value for update flow
                      auth.sendOtpWithPhone(
                        isSignIn: "update", // Use a string to trigger the update flow
                      );
                      
                      Get.snackbar(
                        'Verification',
                        'A verification code has been sent to $phoneNumber',
                        snackPosition: SnackPosition.TOP,
                        backgroundColor: AppColors.PRIMARY_COLOR,
                        colorText: AppColors.WHITE_COLOR,
                      );
                      
                      isLoading.value = false;
                    },
                  ),
                ),
                SizedBox(height: 16),
                // Resend code option
                Obx(() => GestureDetector(
                      onTap: isLoading.value || !isPhoneValid.value
                          ? null
                          : () {
                              final phoneNumber = auth.enterPhoneController.text;
                              if (phoneNumber.isEmpty) {
                                Get.snackbar(
                                  'Error',
                                  'Please enter a phone number',
                                  snackPosition: SnackPosition.TOP,
                                  backgroundColor: Colors.red,
                                  colorText: AppColors.WHITE_COLOR,
                                );
                                return;
                              }
                              
                              // Important: Set the number in AuthController
                              auth.setNumber = phoneNumber;
                              
                              auth.sendOtpWithPhone(
                                isSignIn: "update",
                                resend: true
                              );
                              
                              Get.snackbar(
                                'Resend Code',
                                'A new verification code has been sent to $phoneNumber',
                                snackPosition: SnackPosition.TOP,
                                backgroundColor: AppColors.PRIMARY_COLOR,
                                colorText: AppColors.WHITE_COLOR,
                              );
                            },
                      child: AppText(
                        text: 'Didn’t receive the code? Resend',
                        size: AppDimensions.FONT_SIZE_14,
                        color: isLoading.value || !isPhoneValid.value
                            ? AppColors.GRAY
                            : AppColors.PRIMARY_COLOR,
                        fontWeight: FontWeight.w500,
                      ),
                    )),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}