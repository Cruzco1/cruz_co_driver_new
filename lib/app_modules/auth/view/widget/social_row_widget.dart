import 'dart:io';

import 'package:dropper/app_modules/social_logins/controller/social_auth_controller.dart';

import '../../../../utils/app_imports/app_imports.dart';


socialRowWidget({required SocialAuthController socialAuthController}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 100.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // socialIconWidget(imagePath: AppImages.facebookIcon, onTap: () {
        //   // socialAuthController.lo
        // }),
        // hSizedBox(width: 10),
        if (Platform.isAndroid || Platform.isIOS) ...{
          socialIconWidget(
              imagePath: AppImages.googleIcon,
              onTap: () {
                // socialAuthController.loginInWithGoogle(
                //   isLogin: false,
                //   loginType: LoginType.google.name.toString(),
                // );
              }),
          hSizedBox(width: 10),
          Platform.isAndroid
              ? const SizedBox.shrink()
              : socialIconWidget(
              imagePath: AppImages.appleIcon,
              onTap: () async {
                await socialAuthController.loginWithApple();
              }),
        }

        // socialIconWidget(imagePath: AppImages.twitterIcon, onTap: () {}),
      ],
    ),
  );
}

socialIconWidget({
  String? imagePath,
  VoidCallback? onTap,
  double height = 55,
  double width = 55,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: AppPaddings.defaultPadding,
      height: height,
      width: width,
      decoration: BoxDecoration(
          borderRadius: AppBorderRadius.BORDER_RADIUS_100,
          border: Border.all(color: AppColors.GRAY)),
      child: Center(child: SvgPicture.asset(imagePath!)),
    ),
  );
}
