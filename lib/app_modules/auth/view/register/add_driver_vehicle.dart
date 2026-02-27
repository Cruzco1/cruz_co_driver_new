// Complete AddVehicleScreen.dart with Category Selection
// ignore_for_file: must_be_immutable

import 'dart:io';
import 'package:dropper/app_modules/auth/view/widget/profile_image_bottomsheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../Utils/Loader/app_loader.dart';
import '../../../../utils/app_imports/app_imports.dart';
import '../../controller/auth_controller.dart';
import '../../widgets/pick_image_widget.dart';

class AddVehicleScreen extends StatefulWidget {
  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  int selectedIndex = -1;
  int selectedCategoryIndex = -1;

  AuthController controller = Get.find();
  ImagePicker imagePicker = ImagePicker();

  pickImage(bool isCamera) async {
    var image = await imagePicker.pickImage(
        source: isCamera ? ImageSource.camera : ImageSource.gallery);
    if (image != null) {
      controller.vehicleImages.add(image);
    }
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      controller.getVehicle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Obx(() => controller.isLoading.isTrue
            ? customLoader(AppColors.PRIMARY_COLOR)
            : Column(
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
                            vSizedBox(),
                            underLineTextWidget(
                              text: 'vehicle_detail'.tr,
                              lineLength: Get.width * 0.3,
                            ),
                            vSizedBox(),
                            AppText(
                                text: "let_us_know_how_to_deliver".tr,
                                size: 16,
                                fontWeight: FontWeight.w500),
                            vSizedBox(height: 10),
                            // Vehicle Type Selector
                            GestureDetector(
                              onTap: () => showModalBottomSheet(
                                context: context,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20)),
                                ),
                                builder: (_) => _buildVehicleTypeSheet(),
                              ),
                              child: Container(
                                height: Get.height * 0.065,
                                padding: AppPaddings.defaultPadding8,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        AppBorderRadius.BORDER_RADIUS_10,
                                    border: Border.all(
                                        color: AppColors.GRAY.withAlpha(80))),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(
                                      text: selectedIndex == -1
                                          ? "select_vehicle_type".tr
                                          : controller
                                              .vehicleList[selectedIndex].name!,
                                    ),
                                    Icon(Icons.keyboard_arrow_down_sharp)
                                  ],
                                ),
                              ),
                            ),
                            vSizedBox(),
                            // Vehicle Category Selector
                            GestureDetector(
                              onTap: () => showModalBottomSheet(
                                context: context,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20)),
                                ),
                                builder: (_) => _buildVehicleCategorySheet(),
                              ),
                              child: Container(
                                height: Get.height * 0.065,
                                padding: AppPaddings.defaultPadding8,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        AppBorderRadius.BORDER_RADIUS_10,
                                    border: Border.all(
                                        color: AppColors.GRAY.withAlpha(80))),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(
                                      text: selectedCategoryIndex == -1
                                          ? "Select Vehicle Category".tr
                                          : controller
                                              .vehicleCategoryList[
                                                  selectedCategoryIndex]
                                              .type!,
                                    ),
                                    Icon(Icons.keyboard_arrow_down_sharp)
                                  ],
                                ),
                              ),
                            ),
                            vSizedBox(),
                            nameWidget(
                              text: "correct_registered_number".tr,
                              fontSize: AppDimensions.FONT_SIZE_16,
                              controller: controller.vehicleNumberController,
                              hint: 'vehicle_number'.tr,
                            ),
                            vSizedBox(),
                            underLineTextWidget(
                              text: 'vehicle_images'.tr,
                              lineLength: Get.width * 0.3,
                            ),
                            vSizedBox(height: Get.height * 0.01),
                            Wrap(
                              children: [
                                AppText(
                                  text: "clear_vehicle_images".tr,
                                  size: AppDimensions.FONT_SIZE_14,
                                  fontWeight: FontWeight.w400,
                                  softWrap: true,
                                ),
                              ],
                            ),
                            vSizedBox(height: Get.height * 0.05),
                            Obx(
                              () => controller.vehicleImages.isNotEmpty
                                  ? Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 16.0),
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: [
                                            for (int i = 0;
                                                i <
                                                    controller
                                                        .vehicleImages.length;
                                                i++) ...{
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8.0),
                                                child: Stack(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 8.0,
                                                              right: 8),
                                                      child: SizedBox(
                                                        width: Get.width * 0.3,
                                                        height: Get.width * 0.3,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              AppBorderRadius
                                                                  .BORDER_RADIUS_10,
                                                          child: Image.file(
                                                            File(controller
                                                                .vehicleImages[
                                                                    i]
                                                                .path),
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                        right: 0,
                                                        top: 0,
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            controller
                                                                .removeImage(i);
                                                          },
                                                          child: CircleAvatar(
                                                            radius: 12,
                                                            backgroundColor:
                                                                AppColors
                                                                    .WHITE_COLOR,
                                                            child: CircleAvatar(
                                                              radius: 10,
                                                              backgroundColor:
                                                                  AppColors
                                                                      .PRIMARY_COLOR,
                                                              child: Icon(
                                                                Icons
                                                                    .close_rounded,
                                                                size: 14,
                                                                color: AppColors
                                                                    .WHITE_COLOR,
                                                              ),
                                                            ),
                                                          ),
                                                        ))
                                                  ],
                                                ),
                                              ),
                                            }
                                          ],
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            AppButton(
                                buttonWidth: Get.width,
                                buttonName: 'add_images'.tr,
                                isIcon: true,
                                iconImage: AppImages.cameraSvg,
                                iconSize: 20,
                                borderColor: AppColors.GRAY,
                                buttonColor:
                                    AppColors.WHITE_COLOR.withOpacity(.4),
                                textColor: AppColors.BLACK,
                                onTap: () {
                                  Get.bottomSheet(
                                      pickImageWidget(onCameraTap: () {
                                    pickImage(true);
                                    Get.back();
                                  }, onGalleryTap: () {
                                    pickImage(false);
                                    Get.back();
                                  }));
                                }),
                            vSizedBox(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  children: [
                                    AppText(
                                        text: "capturing_the_images".tr,
                                        size: 12,
                                        color: AppColors.GRAY,
                                        fontWeight: FontWeight.w400),
                                  ],
                                ),
                                vSizedBox(),
                                // Insurance Image Section
                                GestureDetector(
                                  onTap: () {
                                    controller.setShowInsurance =
                                        controller.getShowInsurance == true
                                            ? false
                                            : true;
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        text: "Insurance Active Card Image ".tr,
                                        size: AppDimensions.FONT_SIZE_16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      Obx(() => Icon(
                                            controller.getShowInsurance
                                                ? Icons.arrow_drop_up_outlined
                                                : Icons.arrow_drop_down,
                                            color: AppColors.BLACK,
                                          ))
                                    ],
                                  ),
                                ),
                                vSizedBox(),
                                Obx(() => Visibility(
                                      visible: controller.getShowInsurance,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          AppText(
                                            text:
                                                "Proof of insurance image Georgia Law which is"
                                                    .tr,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          vSizedBox(height: 10),
                                          controller.getInsuranceImagePath != ''
                                              ? imageContainer(
                                                  file: controller
                                                      .getInsuranceImagePath,
                                                  onTap: () {
                                                    controller
                                                        .setInsuranceImagePath = '';
                                                  })
                                              : AppButton(
                                                  buttonWidth: Get.width,
                                                  buttonName: "uploadFile".tr,
                                                  buttonColor:
                                                      AppColors.WHITE_COLOR,
                                                  textColor:
                                                      AppColors.PRIMARY_COLOR,
                                                  borderColor: AppColors
                                                      .PRIMARY_COLOR
                                                      .withAlpha(50),
                                                  onTap: () {
                                                    Get.bottomSheet(
                                                      GalleryCameraBottomSheet(
                                                        isInsuranceImage: true,
                                                      ),
                                                      isScrollControlled: true,
                                                    );
                                                  }),
                                          vSizedBox(height: Get.height * 0.035),
                                        ],
                                      ),
                                    )),
                                vSizedBox(),
                                // Driving License Section
                                GestureDetector(
                                  onTap: () {
                                    controller.setShowDrivingLicense =
                                        controller.getShowDrivingLicense == true
                                            ? false
                                            : true;
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        text: "pleaseAddYourDriverLicense".tr,
                                        size: AppDimensions.FONT_SIZE_16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      Obx(() => Icon(
                                            controller.getShowDrivingLicense
                                                ? Icons.arrow_drop_up_outlined
                                                : Icons.arrow_drop_down,
                                            color: AppColors.BLACK,
                                          ))
                                    ],
                                  ),
                                ),
                                vSizedBox(),
                                Obx(() => Visibility(
                                      visible: controller.getShowDrivingLicense,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          AppText(
                                            text: "frontSide".tr,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          vSizedBox(height: 10),
                                          controller.getFontLicensePath != ''
                                              ? imageContainer(
                                                  file: controller
                                                      .getFontLicensePath,
                                                  onTap: () {
                                                    controller
                                                        .setFontLicensePath = '';
                                                  })
                                              : AppButton(
                                                  buttonWidth: Get.width,
                                                  buttonName: "uploadFile".tr,
                                                  buttonColor:
                                                      AppColors.WHITE_COLOR,
                                                  textColor:
                                                      AppColors.PRIMARY_COLOR,
                                                  borderColor: AppColors
                                                      .PRIMARY_COLOR
                                                      .withAlpha(50),
                                                  onTap: () {
                                                    Get.bottomSheet(
                                                      GalleryCameraBottomSheet(
                                                        isLicenseFront: true,
                                                      ),
                                                      isScrollControlled: true,
                                                    );
                                                  }),
                                          vSizedBox(),
                                          AppText(
                                            text: "backside".tr,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          vSizedBox(height: 10),
                                          controller.getBackLicensePath != ''
                                              ? imageContainer(
                                                  file: controller
                                                      .getBackLicensePath,
                                                  onTap: () {
                                                    controller
                                                        .setBackLicensePath = '';
                                                  })
                                              : AppButton(
                                                  buttonWidth: Get.width,
                                                  buttonName: "uploadFile".tr,
                                                  buttonColor:
                                                      AppColors.WHITE_COLOR,
                                                  textColor:
                                                      AppColors.PRIMARY_COLOR,
                                                  borderColor: AppColors
                                                      .PRIMARY_COLOR
                                                      .withAlpha(50),
                                                  onTap: () {
                                                    Get.bottomSheet(
                                                      GalleryCameraBottomSheet(
                                                        isLicenseBack: true,
                                                      ),
                                                      isScrollControlled: true,
                                                    );
                                                  }),
                                          vSizedBox(height: Get.height * 0.035),
                                        ],
                                      ),
                                    )),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: AppPaddings.defaultPadding,
                    child: Obx(() {
                      return controller.isLoadingAdding.isTrue
                          ? customLoader(AppColors.PRIMARY_COLOR)
                          : AppButton(
                              isCenter: true,
                              buttonWidth: Get.width,
                              buttonName: 'continue'.tr,
                              buttonColor: AppColors.PRIMARY_COLOR,
                              textColor: AppColors.WHITE_COLOR,
                              onTap: () {
                                controller.vehicleValidation(
                                    selectedIndex, selectedCategoryIndex);
                              });
                    }),
                  ),
                ],
              )),
      ),
    );
  }

  Widget imageContainer({
    String? file,
    VoidCallback? onTap,
  }) {
    return SizedBox(
      height: Get.height * 0.22,
      child: Stack(
        children: [
          Container(
            margin: AppPaddings.topOnly,
            width: Get.width,
            height: Get.height * 0.2,
            decoration: BoxDecoration(
                borderRadius: AppBorderRadius.BORDER_RADIUS_05,
                image: DecorationImage(image: FileImage(File(file!)))),
          ),
          Positioned(
              right: 0,
              child: GestureDetector(
                onTap: onTap,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: AppColors.PRIMARY_COLOR,
                  child: Icon(
                    Icons.close,
                    color: AppColors.WHITE_COLOR,
                  ),
                ),
              ))
        ],
      ),
    );
  }

  Widget _buildVehicleTypeSheet() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            text: "Select Vehicle Type",
            size: AppDimensions.FONT_SIZE_18,
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            itemCount: controller.vehicleList.length,
            itemBuilder: (_, index) {
              final vehicle = controller.vehicleList[index];
              return InkWell(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                    controller.selectedVehicleId.value = vehicle.id!;
                  });
                  Get.back();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                                borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                                color: AppColors.PRIMARY_COLOR.withAlpha(30)),
                            padding: AppPaddings.defaultPadding8,
                            child: AppCacheImageView(
                              imageUrl:
                                  ApiConstant.imageBaseUrl + vehicle.logo!,
                              width: 30,
                              height: 30,
                            ),
                          ),
                          const SizedBox(width: 12),
                          AppText(
                            text: vehicle.name!,
                          ),
                        ],
                      ),
                      Divider(
                        color: AppColors.GRAY.withAlpha(30),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleCategorySheet() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            text: "Select Vehicle Category",
            size: AppDimensions.FONT_SIZE_18,
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            itemCount: controller.vehicleCategoryList.length,
            itemBuilder: (_, index) {
              final category = controller.vehicleCategoryList[index];
              return InkWell(
                onTap: () {
                  setState(() {
                    selectedCategoryIndex = index;
                    controller.selectedCategoryId.value = category.id!;
                  });
                  Get.back();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                              color: AppColors.PRIMARY_COLOR.withAlpha(30),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.category,
                              color: AppColors.PRIMARY_COLOR,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AppText(
                              text: category.type ?? "Unknown Category",
                              size: AppDimensions.FONT_SIZE_16,
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: AppColors.GRAY.withAlpha(30),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}