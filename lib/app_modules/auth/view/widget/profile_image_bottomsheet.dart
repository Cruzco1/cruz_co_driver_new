// import 'dart:io';

// import 'package:image_picker/image_picker.dart';

// import '../../../../../utils/app_imports/app_imports.dart';

// // ignore: must_be_immutable
// class GalleryCameraBottomSheet extends StatelessWidget {
//   bool isProofScreen;
//   bool isLicenseFront;
//   bool isLicenseBack;
//   GalleryCameraBottomSheet({
//     super.key,
//     this.isProofScreen = false,
//     this.isLicenseFront = false,
//     this.isLicenseBack = false,
//   });

//   ImagePicker imagePicker = ImagePicker();
//   CameraScreenController cameraController = Get.put(CameraScreenController());
//   AuthController authController = Get.find();
//   // final addProofController = AddProofController.instance;

//   Future addImage({
//     ImageSource? source,
//   }) async {
//     final pickImage =
//         await imagePicker.pickImage(source: source!, imageQuality: 100);
//     if (pickImage == null) return;

//     final pickedImage = File(pickImage.path);
//     if (isProofScreen == true) {
//       // addProofController.setImages(pickedImage.path);
//     } else if (isLicenseFront == true) {
//       authController.setFontLicensePath = pickedImage.path;
//     } else if (isLicenseBack == true) {
//       authController.setBackLicensePath = pickedImage.path;
//     } else {
//       authController.setImagePath = pickedImage.path;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Container(
//         decoration: BoxDecoration(
//             color: AppColors.WHITE_COLOR,
//             borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(10), topRight: Radius.circular(10))),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SizedBox(height: Get.height * 0.015),
//             AppText(
//                 text: 'please_choose_one'.tr,
//                 size: AppDimensions.FONT_SIZE_18,
//                 fontWeight: FontWeight.w600),
//             Padding(
//               padding: const EdgeInsets.all(32.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       Get.back();
//                       addImage(source: ImageSource.camera);
//                     },
//                     child: Container(
//                       width: Get.width * 0.25,
//                       height: Get.width * 0.25,
//                       padding: AppPaddings.defaultPadding,
//                       decoration: BoxDecoration(
//                           color: AppColors.PRIMARY_COLOR,
//                           borderRadius: BorderRadius.circular(10)),
//                       child:    SvgPicture.asset(
//                         AppImages.cameraSvg,
//                         colorFilter: ColorFilter.mode(
//                           AppColors.WHITE_COLOR,
//                           BlendMode.srcIn,
//                         ),
//                         height: 40,
//                       ),
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () {
//                       Get.back();

//                       addImage(source: ImageSource.gallery);
//                     },
//                     child: Container(
//                       width: Get.width * 0.25,
//                       height: Get.width * 0.25,
//                       padding: AppPaddings.defaultPadding,
//                       decoration: BoxDecoration(
//                           color: AppColors.PRIMARY_COLOR,
//                           borderRadius: BorderRadius.circular(10)),
//                       child:    SvgPicture.asset(
//                         AppImages.gallerySvg,
//                         colorFilter: ColorFilter.mode(
//                           AppColors.WHITE_COLOR,
//                           BlendMode.srcIn,
//                         ),
//                         height: 40,
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CameraScreenController extends GetxController {
//   var isPictureSet = false.obs;
//   var picturePath = ''.obs;

//   void setImage(String path) {
//     debugPrint("path $path");
//     picturePath.value = path;
//     isPictureSet.value = true;
//   }
// }
import 'dart:io';

import 'package:image_picker/image_picker.dart';

import '../../../../../utils/app_imports/app_imports.dart';

// ignore: must_be_immutable
class GalleryCameraBottomSheet extends StatelessWidget {
  bool isProofScreen;
  bool isLicenseFront;
  bool isLicenseBack;
  bool isInsuranceImage; // ⭐ YE ADD KARO

  GalleryCameraBottomSheet({
    super.key,
    this.isProofScreen = false,
    this.isLicenseFront = false,
    this.isLicenseBack = false,
    this.isInsuranceImage = false, // ⭐ YE ADD KARO
  });

  ImagePicker imagePicker = ImagePicker();
  CameraScreenController cameraController = Get.put(CameraScreenController());
  AuthController authController = Get.find();

  Future addImage({
    ImageSource? source,
  }) async {
    final pickImage =
        await imagePicker.pickImage(source: source!, imageQuality: 100);
    if (pickImage == null) return;

    final pickedImage = File(pickImage.path);
    if (isProofScreen == true) {
      // addProofController.setImages(pickedImage.path);
    } else if (isLicenseFront == true) {
      authController.setFontLicensePath = pickedImage.path;
    } else if (isLicenseBack == true) {
      authController.setBackLicensePath = pickedImage.path;
    } else if (isInsuranceImage == true) {
      // ⭐ YE CONDITION ADD KARO
      authController.setInsuranceImagePath = pickedImage.path;
    } else {
      authController.setImagePath = pickedImage.path;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.WHITE_COLOR,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10), topRight: Radius.circular(10))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: Get.height * 0.015),
            AppText(
                text: 'please_choose_one'.tr,
                size: AppDimensions.FONT_SIZE_18,
                fontWeight: FontWeight.w600),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                      addImage(source: ImageSource.camera);
                    },
                    child: Container(
                      width: Get.width * 0.25,
                      height: Get.width * 0.25,
                      padding: AppPaddings.defaultPadding,
                      decoration: BoxDecoration(
                          color: AppColors.PRIMARY_COLOR,
                          borderRadius: BorderRadius.circular(10)),
                      child: SvgPicture.asset(
                        AppImages.cameraSvg,
                        colorFilter: ColorFilter.mode(
                          AppColors.WHITE_COLOR,
                          BlendMode.srcIn,
                        ),
                        height: 40,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.back();
                      addImage(source: ImageSource.gallery);
                    },
                    child: Container(
                      width: Get.width * 0.25,
                      height: Get.width * 0.25,
                      padding: AppPaddings.defaultPadding,
                      decoration: BoxDecoration(
                          color: AppColors.PRIMARY_COLOR,
                          borderRadius: BorderRadius.circular(10)),
                      child: SvgPicture.asset(
                        AppImages.gallerySvg,
                        colorFilter: ColorFilter.mode(
                          AppColors.WHITE_COLOR,
                          BlendMode.srcIn,
                        ),
                        height: 40,
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CameraScreenController extends GetxController {
  var isPictureSet = false.obs;
  var picturePath = ''.obs;

  void setImage(String path) {
    debugPrint("path $path");
    picturePath.value = path;
    isPictureSet.value = true;
  }
}
