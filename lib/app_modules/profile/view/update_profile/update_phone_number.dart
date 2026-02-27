import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdatePhoneNumberScreen extends StatefulWidget {
  final String? phoneNumber;
  const UpdatePhoneNumberScreen({super.key, required this.phoneNumber});

  @override
  State<UpdatePhoneNumberScreen> createState() => _UpdatePhoneNumberScreenState();
}

class _UpdatePhoneNumberScreenState extends State<UpdatePhoneNumberScreen> {
  final auth = Get.find<AuthController>();
  final RxBool isPhoneValid = RxBool(false);
  final RxBool isLoading = RxBool(false);
  final TextEditingController phoneController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    // Set initial phone number if provided
    if (widget.phoneNumber != null && widget.phoneNumber!.isNotEmpty) {
      phoneController.text = widget.phoneNumber!;
      auth.setNumber = widget.phoneNumber!;
      validatePhone(widget.phoneNumber!);
    }
  }
  
  // Real-time phone number validation
  void validatePhone(String value) {
    if (value.isEmpty) {
      isPhoneValid.value = false;
      return;
    }
    isPhoneValid.value = RegExp(r'^\+?[1-9]\d{7,14}$').hasMatch(value);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(
          text: 'Update Your Phone Number',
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
                  text: 'Please enter your new phone number to update your profile.',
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
                  controller: phoneController,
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
                  onChanged: (value) {
                    auth.setNumber = value;
                    validatePhone(value);
                  },
                ),
                // Phone validation error message
                Obx(() => isPhoneValid.value || phoneController.text.isEmpty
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
                // Update button with animation
                Obx(() => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  child: AppButton(
                    buttonName: isLoading.value ? 'Updating...' : 'Update Phone Number',
                    buttonColor: (isPhoneValid.value && !isLoading.value) ? AppColors.PRIMARY_COLOR : AppColors.GRAY,
                    textColor: AppColors.WHITE_COLOR,
                    buttonHeight: 50,
                    buttonWidth: Get.width * 0.8,
                    textSize: AppDimensions.FONT_SIZE_16,
                    onTap: () async {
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
                      
                      final newPhoneNumber = phoneController.text.trim();
                      if (newPhoneNumber.isEmpty) {
                        Get.snackbar(
                          'Error',
                          'Please enter a phone number',
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.red,
                          colorText: AppColors.WHITE_COLOR,
                        );
                        return;
                      }
                      
                      // Check if the phone number is the same as the current one
                      if (newPhoneNumber == widget.phoneNumber) {
                        Get.snackbar(
                          'Info',
                          'Please enter a different phone number',
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.orange,
                          colorText: AppColors.WHITE_COLOR,
                        );
                        return;
                      }
                      
                      isLoading.value = true;
                      
                      // Set the new phone number in the controller
                      auth.setNumber = newPhoneNumber;
                      
                      try {
                        await auth.updatePhoneNumber();
                        // Success will be handled in the updatePhoneNumber method
                      } catch (e) {
                        // Error will be handled in the updatePhoneNumber method
                        debugPrint('Error updating phone: $e');
                      } finally {
                        isLoading.value = false;
                      }
                    },
                  ),
                )),
                SizedBox(height: 16),
                // Resend code option
                // Obx(() => GestureDetector(
                //       onTap: isLoading.value || !isPhoneValid.value
                //           ? null
                //           : () {
                //               auth.updatePhoneNumber();
                //               Get.snackbar(
                //                 'Resend Code',
                //                 'A new verification code has been sent to ${auth.enterPhoneController?.text}',
                //                 snackPosition: SnackPosition.TOP,
                //                 backgroundColor: AppColors.PRIMARY_COLOR,
                //                 colorText: AppColors.WHITE_COLOR,
                //               );
                //             },
                //       child: AppText(
                //         text: 'Didn’t receive the code? Resend',
                //         size: AppDimensions.FONT_SIZE_14,
                //         color: isLoading.value || !isPhoneValid.value
                //             ? AppColors.GRAY
                //             : AppColors.PRIMARY_COLOR,
                //         fontWeight: FontWeight.w500,
                //       ),
                //     )),
                // SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
