import '../../../../Utils/app_imports/app_imports.dart';

class SearchPassword extends StatefulWidget {
  const SearchPassword({super.key});

  @override
  State<SearchPassword> createState() => _SearchPasswordState();
}

class _SearchPasswordState extends State<SearchPassword> {
  final auth = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('search_password'.tr),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'enter_phone_to_search'.tr,
              style: Get.textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            AppTextField(
              textInputType: TextInputType.phone,
              controller: auth.enterPhoneController,
              borderRadius: AppBorderRadius.BORDER_RADIUS_10,
              hint: 'search_by_phone_number'.tr,
            ),
            const SizedBox(height: 20),
            AppButton(
              paddingButton: 16,
              buttonWidth: Get.width,
              buttonName: 'search'.tr,
              buttonColor: AppColors.PRIMARY_COLOR,
              textColor: AppColors.WHITE_COLOR,
              onTap: () {
                auth.setNumber = auth.enterPhoneController.text;
                auth.sendOtpWithPhone(
                  isSignIn: "forgetPassword",
                );
              },
              isCenter: true,
            )
          ],
        ),
      ),
    );
  }
}
