import 'dart:io';



import 'package:dropper/app_modules/auth/view/widget/dob_widget.dart';
import 'package:dropper/app_modules/auth/view/widget/profile_image_bottomsheet.dart';

import '../../../../utils/app_imports/app_imports.dart';
import '../../../../utils/loader/app_loader.dart';


class AddAdditionalDetail extends StatefulWidget {
  const AddAdditionalDetail({super.key});

  @override
  State<AddAdditionalDetail> createState() => _AddAdditionalDetailState();
}

class _AddAdditionalDetailState extends State<AddAdditionalDetail> {
  AuthController authController = Get.find();



  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      initialDate: null,
      firstDate: DateTime.now().subtract(const Duration(days: 80 * 365)),
      lastDate: DateTime.now().subtract(const Duration(days: 18 * 365)),
    );
    if (picked != null && picked != authController.selectedDate) {
      setState(() {
        authController.selectedDate = picked;
      });
    }
  }

  @override
  void initState() {
    authController.setImagePath = '';
    authController.setFontLicensePath = '';
    authController.setBackLicensePath = '';
    super.initState();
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
                          text: 'additionalInformation'.tr,
                          lineLength: Get.width * 0.55,
                        ),
                        vSizedBox(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Get.bottomSheet(
                                          GalleryCameraBottomSheet(),
                                          isScrollControlled: true,
                                        );
                                      },
                                      child: Obx(() => CircleAvatar(
                                        radius: 71,
                                        backgroundColor: AppColors.PRIMARY_COLOR,
                                        child: CircleAvatar(
                                          radius: 70,
                                          backgroundColor:
                                          AppColors.LIGHT_GREY_COLOR,
                                          backgroundImage: FileImage(
                                            File(
                                              authController.getImagePath,
                                            ),
                                          ),
                                          child:
                                          authController.getImagePath != ''
                                              ? null
                                              : Icon(
                                            Icons.person_2_outlined,
                                            size: 60,
                                            color: AppColors.GRAY,
                                          ),
                                        ),
                                      )),
                                    ),
                                    Positioned(
                                        right: 10,
                                        bottom: 5,
                                        child: GestureDetector(
                                          onTap: () {
                                            Get.bottomSheet(
                                              GalleryCameraBottomSheet(),
                                              isScrollControlled: true,
                                            );
                                          },
                                          child: CircleAvatar(
                                            radius: 16,
                                            backgroundColor: AppColors.PRIMARY_COLOR,
                                            child:   SvgPicture.asset(
                                              AppImages.cameraSvg,
                                              colorFilter: ColorFilter.mode(
                                                AppColors.WHITE_COLOR,
                                                BlendMode.srcIn,
                                              ),
                                              height: 18,
                                            ),
                                          ),
                                        ))
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                        vSizedBox(),
                       nameWidget(
                              text: "first_legal_name".tr,

                              fontSize: AppDimensions.FONT_SIZE_16,
                              controller: authController.firstNameController,
                    ),
                        vSizedBox(height: 10),
                        nameWidget(
                          text: "middle_legal_name".tr,

                          fontSize: AppDimensions.FONT_SIZE_16,
                          controller: authController.middleNameController,
                        ),
                        vSizedBox(),
                        nameWidget(
                          text: "last_legal_name".tr,

                          fontSize: AppDimensions.FONT_SIZE_16,
                          controller: authController.lastNameController,
                        ),
                        vSizedBox(),
                        AppText(
                          text: 'correctDOB'.tr,
                          size: AppDimensions.FONT_SIZE_16,
                          fontWeight: FontWeight.w500,
                        ),
                        vSizedBox(height: 10),
                        dobWidget(
                          context: context,
                          date: authController.selectedDate,
                          onTap: () {
                            _selectDate(context);
                          },
                        ),
                      ],
                    ),
                  ),
                )),
            vSizedBox(height: 10),
            Padding(
              padding: AppPaddings.horizontal,
              child: Column(
                children: [
                  Obx(() => authController.isAdditionalLoading .isTrue
                      ? customLoader(AppColors.PRIMARY_COLOR)
                      : AppButton(
                      buttonWidth: Get.width,
                      buttonName: 'submit'.tr,
                      buttonColor: AppColors.PRIMARY_COLOR,
                      textColor: AppColors.WHITE_COLOR,
                      onTap: () {
                        authController.additionalInfoValidation();

                        // Get.toNamed(Routes.driverAddressScreen);
                      })),
                  vSizedBox(),
                  // AppButton(
                  //     buttonWidth: Get.width,
                  //     buttonName: 'next'.tr,
                  //     buttonColor: AppColors.PRIMARY_COLOR,
                  //     textColor: AppColors.WHITE_COLOR,
                  //     onTap: () {
                  //       authController.isLoading(false);
                  //       // Get.toNamed(Routes.vehicleInformation);
                  //     }),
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

// appTextField({
//   double? width,
//   TextEditingController? controller,
//   String? hint,
//   TextInputType keyBoardType = TextInputType.text,
//   List<TextInputFormatter>? inputFormatters,
// }) {
//   return SizedBox(
//     width: width,
//     child: AppTextField(
//       controller: controller!,
//       borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//       textInputType: keyBoardType,
//       hint: hint!,
//     ),
//   );
// }
