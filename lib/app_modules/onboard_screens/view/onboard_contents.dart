// import 'package:dropper/Utils/app_imports/app_imports.dart';

import '../../../utils/app_imports/app_imports.dart';

class OnboardingContents {
  final String title;
  final String image;
  final String desc;

  OnboardingContents({
    required this.title,
    required this.image,
    required this.desc,
  });
}

List<OnboardingContents> contents = [
  OnboardingContents(
      title: "deliver_and_get_paid",
      image: AppImages.onboarding1Svg,
      desc: "deliver_and_get_paid_des"),
  OnboardingContents(
      title: "make_money_and_withdraw",
      image: AppImages.onboarding2Svg,
      desc: "make_money_and_withdraw_des"),
];
