import '../../../../Utils/app_imports/app_imports.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final auth = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('forgot_password'.tr),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'reset_instructions'.tr,
              style: Get.textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            AppTextField(
              isEnabled: false,
              // isEditable: true,
              controller: TextEditingController(
                text: auth.getNumber,
              ),
              borderRadius: AppBorderRadius.BORDER_RADIUS_10,
              hint: 'enter_email_or_phone'.tr,
              textInputType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: auth.passwordController,
              borderRadius: AppBorderRadius.BORDER_RADIUS_10,
              hint: 'enter_email_or_phone'.tr,
              textInputType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            AppButton(
              buttonName: 'send_reset_link'.tr,
              onTap: () {
                auth.forgetPasswordWithPhone();
                // Call your API or logic here
              },
              buttonColor: AppColors.PRIMARY_COLOR,
              textColor: AppColors.WHITE_COLOR,
              isCenter: true,
              paddingButton: 16,
              buttonWidth: Get.width,
            ),
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () {
                  Get.offAndToNamed(Routes.loginScreen);
                },
                child: Text('back_to_login'.tr),
              ),
            )
          ],
        ),
      ),
    );
  }
}
