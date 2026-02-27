// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/auth/controller/auth_controller.dart';

import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/utils/Widgets/custom_stepper.dart';
import 'package:dropper/utils/loader/app_loader.dart';

import '../../../../data/data_sources/remote/api_manager.dart';
import '../../../../utils/app_imports/app_imports.dart';

class RegisterSuccessView extends StatefulWidget {
  const RegisterSuccessView({super.key});

  @override
  State<RegisterSuccessView> createState() => _RegisterSuccessViewState();
}

class _RegisterSuccessViewState extends State<RegisterSuccessView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PrimaryAppBar(
            appBarColor: AppColors.WHITE_COLOR,
            isDivider: true,
            prefixColor: AppColors.BLACK,
          ),
          Expanded(
              child: Padding(
            padding: AppPaddings.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                vSizedBox(),
                AppText(
                  text: 'Hi ${AuthService.instance.userName}',
                  size: AppDimensions.FONT_SIZE_20,
                  fontWeight: FontWeight.w600,
                  softWrap: true,
                ),
                vSizedBox(height: 10),
                AppText(
                  text: 'you_almost_there'.tr,
                  size: AppDimensions.FONT_SIZE_16,
                  fontWeight: FontWeight.w500,
                  softWrap: true,
                ),
                vSizedBox(),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 1,
                  itemBuilder: (context, index) {
                    return ExpandableStepItem(
                      index: index,
                      title: titleForStepper(index),
                      isLast: index == 3 - 1,
                      content: stepperWidgets(index),
                    );
                  },
                ),
              ],
            ),
          ))
        ],
      ),
    );
  }
}

String titleForStepper(int index) {
  if (index == 0) {
    return "your_profile_under_review".tr;
  } else if (index == 1) {
    return "".tr;
  } else if (index == 2) {
    return "".tr;
  }
  return '';
}

var isLoading = false.obs;
checkDriverStatus() async {
  try {
    isLoading.value = true;
    // AuthModel? auth = AuthService.instance.authModel;
    //  debugPrint('......................${auth!.toJson()}');
    var response = await ApiManager()
        .requestAPI(ApiConstant.check_driver_profile, method: APIMethod.get);

    // debugPrint('...............$response');
    var jsonData = jsonDecode(response.toString());
    if (jsonData['message'] == 'Driver not approved') {
      appToastView(title: jsonData['message'].toString());
      //  Get.offAllNamed(Routes.registerSuccess);
    } else {
      Get.offAllNamed(Routes.dashBoard, arguments: {
        "index": 0,
      });
    }
  } catch (e) {
  } finally {
    isLoading.value = false;
  }
}

Widget stepperWidgets(int index) {
  if (index == 0) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: "hang_tight_reviewing".tr,
          softWrap: true,
        ),
        vSizedBox(height: 10),
        Obx(
          () => isLoading.value
              ? Center(
                  child: customLoader(AppColors.PRIMARY_COLOR),
                )
              : AppButton(
                  buttonWidth: Get.width * 0.35,
                  buttonHeight: Get.height * 0.045,
                  textSize: AppDimensions.FONT_SIZE_12,
                  buttonName: "contact_admin".tr,
                  buttonColor: AppColors.PRIMARY_COLOR,
                  textColor: AppColors.WHITE_COLOR,
                  onTap: () {
                    checkDriverStatus();
                  }),
        )
      ],
    );
  } else if (index == 1) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: "set_up_your_payout".tr,
          softWrap: true,
        ),
        vSizedBox(height: 10),
        AppButton(
            buttonWidth: Get.width * 0.35,
            buttonHeight: Get.height * 0.045,
            textSize: AppDimensions.FONT_SIZE_12,
            buttonName: "add_details".tr,
            buttonColor: AppColors.PRIMARY_COLOR,
            textColor: AppColors.WHITE_COLOR,
            onTap: () {
              Get.toNamed(Routes.bankDetailView);
            }),
      ],
    );
  } else if (index == 2) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: "all_set_up_first_delivery_awaits".tr,
          softWrap: true,
        ),
        vSizedBox(height: 10),
        AppButton(
            buttonWidth: Get.width * 0.35,
            buttonHeight: Get.height * 0.045,
            textSize: AppDimensions.FONT_SIZE_12,
            buttonName: "lets_go".tr,
            buttonColor: AppColors.PRIMARY_COLOR,
            textColor: AppColors.WHITE_COLOR,
            onTap: () {
              debugPrint(
                  "Token:: ${storageBox.read(StorageConstants.userToken)}");
              if (AuthService.instance.profileStatus == true) {
                Get.toNamed(Routes.dashBoard, arguments: {
                  "index": 0,
                });
              } else {
                Get.toNamed(Routes.dashBoard, arguments: {
                  "index": 0,
                });
              }
            }),
      ],
    );
  }
  return SizedBox.shrink();
}
