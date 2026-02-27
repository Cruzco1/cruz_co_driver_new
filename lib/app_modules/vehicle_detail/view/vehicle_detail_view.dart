// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/vehicle_detail/controller/vehicle_detail_controller.dart';
import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';
import '../controller/vehicle_detail_controller.dart';

class VehicleDetailView extends GetView<VehicleDetailController> {
  const VehicleDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            PrimaryAppBar(
              isImage: false,
              title: "vehicleInformation".tr,
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: AppPaddings.defaultPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: AppCacheImageView(
                        imageUrl:
                            'https://elements-cover-images-0.imgix.net/b96e041f-0185-4e52-891b-c65bb0f58c9a?auto=compress%2Cformat&fit=max&w=1170&s=9a874ba6640e3a5199f01bedb48d9f2b',
                        height: Get.height * .2,
                        width: Get.height * .2,
                      ),
                    ),
                    vSizedBox(),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.WHITE_COLOR,
                          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.GRAY.withOpacity(.07),
                                spreadRadius: 5,
                                blurRadius: 5)
                          ]),
                      child: Padding(
                        padding: AppPaddings.defaultPadding,
                        child: Column(
                          children: [
                            AppText(
                                text: 'Midsize',
                                size: AppDimensions.FONT_SIZE_20,
                                fontWeight: FontWeight.w600),
                            vSizedBox(height: Get.height * 0.01),
                            AppText(
                                text:
                                    'Transport Longer items like Boxes, TV, Appliances or other materials',
                                size: AppDimensions.FONT_SIZE_16,
                                textAlign: TextAlign.center,
                                fontWeight: FontWeight.w400),
                          ],
                        ),
                      ),
                    ),
                    vSizedBox(),
                    AppText(
                        text: 'Vehicle Brand',
                        size: AppDimensions.FONT_SIZE_16,
                        fontWeight: FontWeight.w500),
                    vSizedBox(height: Get.height * 0.01),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.WHITE_COLOR,
                          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.GRAY.withOpacity(.07),
                                spreadRadius: 5,
                                blurRadius: 5)
                          ]),
                      child: AppTextField(
                        hint: 'Toyota',
                        borderColor: AppColors.TRANSPARENT_COLOR,
                        enableBorderColor: AppColors.TRANSPARENT_COLOR,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                      ),
                    ),
                    vSizedBox(),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                  text: 'Model',
                                  size: AppDimensions.FONT_SIZE_16,
                                  fontWeight: FontWeight.w500),
                              vSizedBox(height: Get.height * 0.01),
                              Container(
                                decoration: BoxDecoration(
                                    color: AppColors.WHITE_COLOR,
                                    borderRadius:
                                        AppBorderRadius.BORDER_RADIUS_10,
                                    boxShadow: [
                                      BoxShadow(
                                          color:
                                              AppColors.GRAY.withOpacity(.07),
                                          spreadRadius: 5,
                                          blurRadius: 5)
                                    ]),
                                child: AppTextField(
                                  hint: 'Corolla',
                                  borderColor: AppColors.TRANSPARENT_COLOR,
                                  enableBorderColor:
                                      AppColors.TRANSPARENT_COLOR,
                                  borderRadius:
                                      AppBorderRadius.BORDER_RADIUS_10,
                                ),
                              )
                            ],
                          ),
                        ),
                        hSizedBox(),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                  text: 'Year',
                                  size: AppDimensions.FONT_SIZE_16,
                                  fontWeight: FontWeight.w500),
                              vSizedBox(height: Get.height * 0.01),
                              Container(
                                decoration: BoxDecoration(
                                    color: AppColors.WHITE_COLOR,
                                    borderRadius:
                                        AppBorderRadius.BORDER_RADIUS_10,
                                    boxShadow: [
                                      BoxShadow(
                                          color:
                                              AppColors.GRAY.withOpacity(.07),
                                          spreadRadius: 5,
                                          blurRadius: 5)
                                    ]),
                                child: AppTextField(
                                  hint: '2018',
                                  borderColor: AppColors.TRANSPARENT_COLOR,
                                  enableBorderColor:
                                      AppColors.TRANSPARENT_COLOR,
                                  borderRadius:
                                      AppBorderRadius.BORDER_RADIUS_10,
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    vSizedBox(),
                    AppText(
                        text: 'license Plate',
                        size: AppDimensions.FONT_SIZE_16,
                        fontWeight: FontWeight.w500),
                    vSizedBox(height: Get.height * 0.01),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.WHITE_COLOR,
                          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.GRAY.withOpacity(.07),
                                spreadRadius: 5,
                                blurRadius: 5)
                          ]),
                      child: AppTextField(
                        hint: '43A 36.82',
                        borderColor: AppColors.TRANSPARENT_COLOR,
                        enableBorderColor: AppColors.TRANSPARENT_COLOR,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                      ),
                    ),
                    vSizedBox(),
                    AppText(
                        text: 'Vehicle Images',
                        size: AppDimensions.FONT_SIZE_16,
                        fontWeight: FontWeight.w500),
                    vSizedBox(height: Get.height * 0.01),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (int i = 0; i < 3; i++) ...{
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: AppCacheImageView(
                                imageUrl:
                                    'https://elements-cover-images-0.imgix.net/b96e041f-0185-4e52-891b-c65bb0f58c9a?auto=compress%2Cformat&fit=max&w=1170&s=9a874ba6640e3a5199f01bedb48d9f2b',
                                height: Get.height * .1,
                                width: Get.height * .1,
                              ),
                            ),
                          }
                        ],
                      ),
                    ),
                    vSizedBox(),
                    AppText(
                        text: 'Document Images',
                        size: AppDimensions.FONT_SIZE_16,
                        fontWeight: FontWeight.w500),
                    vSizedBox(height: Get.height * 0.01),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (int i = 0; i < 4; i++) ...{
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: AppCacheImageView(
                                imageUrl:
                                    'https://images.pexels.com/photos/261621/pexels-photo-261621.jpeg?auto=compress&cs=tinysrgb&w=1600',
                                height: Get.height * .1,
                                width: Get.height * .1,
                              ),
                            ),
                          }
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
            Padding(
              padding: AppPaddings.defaultPadding,
              child: AppButton(
                  buttonWidth: Get.width,
                  buttonName: 'updateVehicleInformation'.tr,
                  buttonColor: AppColors.PRIMARY_COLOR,
                  textColor: AppColors.WHITE_COLOR,
                  onTap: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
