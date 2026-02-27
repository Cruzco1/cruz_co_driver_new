// import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/auth/model/auth_model.dart';
import 'package:dropper/data/services/auth_services.dart';

import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../auth/model/logged_in_user_response_model.dart' hide Image;
// import '../../auth/model/logged_in_user_response_model.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({Key? key}) : super(key: key);

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  bool animate = false;

  @override
  void initState() {
    super.initState();
    startAnimation();
    // AuthService.instance.clearAuth();
  }

  AuthController authController = Get.find();
  Future startAnimation() async {
    await Future.delayed(Duration.zero);
    setState(() {
      animate = true;
    });

   authController.checkLoginSignupStatus();
    setState(() {
      animate = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.PRIMARY_COLOR.withAlpha(50),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.center,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 1000),
                opacity: animate ? 1 : 0,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.WHITE_COLOR,
                  ),
                  child: Image.asset(
                    AppImages.ethnoCartLogoWhite,
                    color: AppColors.PRIMARY_COLOR,
                    height: Get.height * 0.3,
                    // width: Get.width / 2,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ));
  }
}
