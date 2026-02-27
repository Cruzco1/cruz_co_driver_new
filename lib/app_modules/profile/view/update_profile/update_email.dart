import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';

class UpdateEmailScreen extends StatefulWidget {
  const UpdateEmailScreen({super.key});

  @override
  State<UpdateEmailScreen> createState() => _UpdateEmailScreenState();
}

class _UpdateEmailScreenState extends State<UpdateEmailScreen> {
  final auth = Get.find<AuthController>();
  final RxBool isEmailValid = RxBool(false);
  final RxBool isLoading = RxBool(false);

  // Real-time email validation
  void validateEmail(String value) {
    if (value.isEmpty) {
      isEmailValid.value = false;
      return;
    }
    isEmailValid.value =
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value);
  }

  @override
  void initState() {
    super.initState();
    // Initialize validation state
    validateEmail(auth.emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(
          text: 'update_your_email'.tr,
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
            padding: AppPaddings.horizontal,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                // Custom message
                AppText(
                  text: 'please_update_email'.tr,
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
                // Editable email field
                AppTextField(
                  hint: "Email Address",
                  controller: auth.emailController,
                  isEnabled: true,
                  borderRadius: BorderRadius.circular(12),
                  borderColor: AppColors.GRAY,
                  textInputType: TextInputType.emailAddress,
                  isPrefix: true,
                  icon: Icon(
                    Icons.email_outlined,
                    color: AppColors.GRAY,
                  ),
                  maxLines: 1,
                  onChanged: validateEmail,
                ),
                // Email validation error message
                Obx(() =>
                    isEmailValid.value || auth.emailController.text.isEmpty
                        ? SizedBox.shrink()
                        : Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: AppText(
                              text: 'please_enter_valid_email'.tr,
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
                        buttonName:
                            isLoading.value ? 'Updating...' : 'Update Email',
                        buttonColor: (isEmailValid.value && !isLoading.value)
                            ? AppColors.PRIMARY_COLOR
                            : AppColors.GRAY,
                        textColor: AppColors.WHITE_COLOR,
                        buttonHeight: 50,
                        buttonWidth: Get.width,
                        textSize: AppDimensions.FONT_SIZE_16,
                        onTap: () async {
                          if (!isEmailValid.value || isLoading.value) {
                            return;
                          }

                          final newEmail = auth.emailController.text.trim();
                          if (newEmail.isEmpty) {
                            return;
                          }

                          isLoading.value = true;

                          try {
                            await auth.updateEmail();
                            debugPrint("Before Update Token ${AuthService.instance.userToken}");
                            // Success will be handled in the updateEmail method
                          } catch (e) {
                            // Error will be handled in the updateEmail method
                            debugPrint('Error updating email: $e');
                          } finally {
                            isLoading.value = false;
                          }
                        },
                      ),
                    )),
                SizedBox(height: 16),
                // Resend verification option
                // Obx(() => GestureDetector(
                //       onTap: isLoading.value || !isEmailValid.value
                //           ? null
                //           : () async {
                //               final currentEmail = auth.emailController.text.trim();
                //
                //
                //               try {
                //                 await auth.sendOtp(currentEmail);
                //               } catch (e) {
                //
                //               }
                //             },
                //       child: AppText(
                //         text: 'send_verification_email'.tr,
                //         size: AppDimensions.FONT_SIZE_14,
                //         color: isLoading.value || !isEmailValid.value
                //             ? AppColors.GRAY
                //             : AppColors.PRIMARY_COLOR,
                //         fontWeight: FontWeight.w500,
                //       ),
                //     )),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
