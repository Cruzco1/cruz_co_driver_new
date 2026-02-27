// ignore_for_file: must_be_immutable, avoid_print

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constants/app_images.dart';

class ProfileImage extends StatelessWidget {
  String? profileImage;
  double? radius;

  ProfileImage({Key? key, this.profileImage, this.radius}) : super(key: key);

  var profileController = Get.put(ProfileImageController());

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: "$profileImage",
      imageBuilder: (context, imageProvider) => CircleAvatar(
        backgroundColor: Colors.grey[200],
        radius: Get.width * radius!,
        backgroundImage: imageProvider,
        onBackgroundImageError: (error, stackTrace) {
          print('onBackgroundImageError $error');
          // Image.asset(Images.app_logo,fit: BoxFit.fitWidth);

          profileController.updateStatus(true);
          // profileController.isError.value=true;
          // Image.network(Images.profileAvatar, fit: BoxFit.fitWidth);
        },
      ),
      placeholder: (context, url) => Container(
        width: 20,
        height: 20,
        margin: const EdgeInsets.all(10),
        child: const CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      ),
      errorWidget: (context, url, error) => CircleAvatar(
        radius: Get.width * radius!,
        backgroundColor: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Image.asset(
            AppImages.placeHolder, //ic_profile_user,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );

    // return Obx(() => profileController.isError.value
    //     ? CircleAvatar(
    //         backgroundColor: Colors.grey[200],
    //         radius: AppConfig(context).width * radius!,
    //         backgroundImage: const AssetImage(
    //             // '${AppConstants.profileImageBaseUrl}$profileImage',
    //             Images.ic_profile_user),
    //         onBackgroundImageError: (error, stackTrace) {
    //           print('onBackgroundImageError $error');
    //
    //           // Image.network(Images.profileAvatar, fit: BoxFit.fitWidth);
    //         },
    //       )
    //     : CircleAvatar(
    //         backgroundColor: Colors.grey[200],
    //         radius: AppConfig(context).width * radius!,
    //         backgroundImage: NetworkImage(
    //           // '${AppConstants.profileImageBaseUrl}$profileImage',
    //           '$profileImage',
    //         ),
    //         onBackgroundImageError: (error, stackTrace) {
    //           print('onBackgroundImageError $error');
    //           // Image.asset(Images.app_logo,fit: BoxFit.fitWidth);
    //
    //           profileController.updateStatus(true);
    //           // profileController.isError.value=true;
    //           // Image.network(Images.profileAvatar, fit: BoxFit.fitWidth);
    //         },
    //       ));
  }
}

class CustomProfileImage extends StatelessWidget {
  String profileImage;
  double? width = Get.width * .15;
  double? height = Get.width * .15;

  // double? radius;
  // Context ctx
  CustomProfileImage({
    Key? key,
    required this.profileImage,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      // borderRadius: BorderRadius.circular(200.0),
      borderRadius: BorderRadius.circular(300.0),

      child: Container(
          // color: Colors.grey[200],
          width: width,
          height: height,
          child: FadeInImage(
            width: width,
            height: height,
            image: NetworkImage(
              profileImage,
            ),
            placeholder: AssetImage(AppImages.placeHolder),
            imageErrorBuilder: (context, error, stackTrace) {
              return Image.asset(AppImages.placeHolder, fit: BoxFit.fill);
            },
            fit: BoxFit.cover,
          )),
    );
  }
}

class ProfileImageController extends GetxController {
  var isError = false.obs;

  updateStatus(var value) {
    isError.value = value;
    update();
  }

  @override
  void dispose() {
    Get.delete<ProfileImageController>();
    super.dispose();
  }
}
