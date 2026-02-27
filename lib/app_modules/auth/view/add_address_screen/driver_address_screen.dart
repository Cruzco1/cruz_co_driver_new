import 'dart:io';

import 'package:dropper/app_modules/auth/view/widget/dob_widget.dart';
import 'package:dropper/app_modules/auth/view/widget/profile_image_bottomsheet.dart';
import 'package:dropper/utils/search_address/model/location_result_model.dart';

import '../../../../utils/app_imports/app_imports.dart';
import '../../../../utils/loader/app_loader.dart';

class DriverAddressScreen extends StatefulWidget {
  const DriverAddressScreen({super.key});

  @override
  State<DriverAddressScreen> createState() => _DriverAddressScreenState();
}

class _DriverAddressScreenState extends State<DriverAddressScreen> {
  AuthController authController = Get.find();


  @override
  void initState() {
    super.initState();
  }

  void navigateToSearchAddress() async {
    final result = await Get.toNamed(Routes.searchAddAddress);

    if (result != null && result is LocationResult) {
      debugPrint("Returned from address screen: ${result.toString()}");

      // Use the values anywhere
      setState(() {
        authController.addressController.text = result.fullAddress??"";
        authController.countryController.text = result.country??"";
        authController.cityController.text = result.city??"";
        authController.zipCodeController.text = result.zipCode??"";
        authController.driverLat.value = result.latitude??0.0;
        authController.driverLong.value = result.longitude ??0.0;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                    underLineTextWidget(
                      text: 'let_get_your_address_details'.tr,
                      lineLength: Get.width * 0.65,
                    ),
                    vSizedBox(),
                    GestureDetector(
                      onTap:navigateToSearchAddress,
                      child:    nameWidget(
                        isEnabled: false,
                        text: "address".tr,
                        fontSize: AppDimensions.FONT_SIZE_16,
                        controller: authController.addressController,
                      ),),

                    vSizedBox(),
                    nameWidget(
                      text: "apt_po_box".tr,
                      fontSize: AppDimensions.FONT_SIZE_16,
                      controller: authController.aptPoBoxController,
                    ),
                    vSizedBox(),
                    Row(
                      children: [
                        Expanded(child:     nameWidget(
                          text: "city".tr,
                          fontSize: AppDimensions.FONT_SIZE_16,
                          controller: authController.cityController,
                        ),),
                        hSizedBox(width: 10),
                        Expanded(child:     nameWidget(
                          text: "state".tr,
                          fontSize: AppDimensions.FONT_SIZE_16,
                          controller: authController.stateController,
                        ),)


                      ],
                    ),
                    vSizedBox(),
                    Row(
                      children: [
                        Expanded(child:     nameWidget(
                          text: "country".tr,
                          fontSize: AppDimensions.FONT_SIZE_16,
                          controller: authController.countryController,
                        ),),
                        hSizedBox(width: 10),
                        Expanded(child:     nameWidget(
                          text: "zipCode".tr,
                          fontSize: AppDimensions.FONT_SIZE_16,
                          controller: authController.zipCodeController,
                        ),)


                      ],
                    ),
           
                    vSizedBox(),
                  ],
                ),
              ),
            )),
            Padding(
              padding: AppPaddings.horizontal,
              child: Column(
                children: [
                  Obx(() => authController.addAddressLoading.isTrue
                      ? customLoader(AppColors.PRIMARY_COLOR)
                      : AppButton(
                          buttonWidth: Get.width,
                          buttonName: 'next'.tr,
                          buttonColor: AppColors.PRIMARY_COLOR,
                          textColor: AppColors.WHITE_COLOR,
                          onTap: () {
                            authController.addressValidation();
                            // Get.toNamed(Routes.vehicleInformation);
                          })),
                  vSizedBox(),
                  vSizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
