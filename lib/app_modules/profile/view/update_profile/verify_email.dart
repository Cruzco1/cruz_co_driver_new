import 'package:dropper/Utils/Loader/app_loader.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';

class VerifyEmailScreen extends StatelessWidget {
  final String email;
  final AuthController auth = Get.find<AuthController>();
  VerifyEmailScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(
          text: 'verify_your_email'.tr,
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
                // Illustration or Icon
                // Icon(
                //   Icons.email_rounded,
                //   size: 80,
                //   color: AppColors.PRIMARY_COLOR.withOpacity(0.9),
                // ),
                // SizedBox(height: 24),
                // Custom message
                AppText(
                  text: 'please_verify_email'.tr,
                  size: AppDimensions.FONT_SIZE_14,
                  color: AppColors.BLACK,
                  // fontWeight: FontWeight.w600,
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
                // AppText(
                //   text: email,
                //   size: AppDimensions.FONT_SIZE_16,
                //   color: AppColors.GRAY,
                //   textAlign: TextAlign.center,
                // ),
                // SizedBox(height: 32),
                // Disabled email field
                AppTextField(
                  hint: "Email Address",
                  controller: TextEditingController(text: email),
                  isEnabled: false,
                  borderRadius: BorderRadius.circular(12),
                  borderColor: AppColors.GRAY,
                  textInputType: TextInputType.emailAddress,
                  isPrefix: true,
                  icon: Icon(
                    Icons.email_outlined,
                    color: AppColors.GRAY,
                  ),
                  maxLines: 1,
                ),
                SizedBox(height: 32),

                // Verify button with animation
                AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  child: Obx(
                    () => auth.isLoading.isTrue
                        ? customLoader(AppColors.PRIMARY_COLOR)
                        : AppButton(
                            buttonName: 'Verify Email',
                            buttonColor: AppColors.PRIMARY_COLOR,
                            textColor: AppColors.WHITE_COLOR,
                            //borderRadius: BorderRadius.circular(12),
                            buttonHeight: 50,
                            buttonWidth: Get.width,
                            // paddingButton: AppDimensions.FONT_SIZE_16,
                            // textSize: AppDimensions.FONT_SIZE_16,
                            onTap: () {
                              // Add your verification logic here
                              // For example, you can call an API to send a verification link,

                              // or navigate to another screen.
                              auth.emailController.text = email;
                              auth.sendOtp(email);
                              debugPrint('Verification link sent to $email');
                            },
                          ),
                  ),
                ),
                SizedBox(height: 16),
                // Resend link option
                // GestureDetector(
                //   onTap: () {
                //      auth.sendOtp(email);
                //     // Add resend link logic here
                //     Get.snackbar(
                //       'Resend Link',
                //       'A new verification link has been sent to $email',
                //       snackPosition: SnackPosition.TOP,
                //       backgroundColor: AppColors.PRIMARY_COLOR,
                //       colorText: AppColors.WHITE_COLOR,
                //     );
                //   },
                //   child: AppText(
                //     text: 'Didn’t receive the link? Resend',
                //     size: AppDimensions.FONT_SIZE_14,
                //     color: AppColors.PRIMARY_COLOR,
                //     fontWeight: FontWeight.w500,
                //   ),
                // ),
                // SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
