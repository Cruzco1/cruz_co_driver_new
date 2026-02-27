import 'package:dropper/app_modules/auth/controller/auth_controller.dart';
import 'package:dropper/app_modules/auth/view/login/login_screen.dart';
import 'package:dropper/app_modules/auth/view/register/sign_up_screen.dart';
import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';

class MainAuthScreen extends StatefulWidget {
  const MainAuthScreen({super.key});

  @override
  State<MainAuthScreen> createState() => _MainAuthScreenState();
}

class _MainAuthScreenState extends State<MainAuthScreen>
    with SingleTickerProviderStateMixin {
  AuthController authController = Get.find();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.WHITE_COLOR,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // App Bar
              PrimaryAppBar(
                appBarColor: AppColors.WHITE_COLOR,
                isPrefix: false,
              ),
          
              // Hero Image Section - Fixed Height
              Container(
                height: Get.height * 0.5,
                width: Get.width,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/main_auth.png'),
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
          
              // Content Section - No Expanded, just natural height
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        
                        // Welcome Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.waving_hand,
                                size: 14,
                                color: AppColors.PRIMARY_COLOR,
                              ),
                              const SizedBox(width: 6),
                              AppText(
                                text: "welcome_driver_app".tr,
                                size: AppDimensions.FONT_SIZE_11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.PRIMARY_COLOR,
                              ),
                            ],
                          ),
                        ),
          
                        const SizedBox(height: 12),
          
                        // Main Heading
                        AppText(
                          text: "signup_driver_cta".tr,
                          fontWeight: FontWeight.w700,
                          size: AppDimensions.FONT_SIZE_20,
                          softWrap: true,
                          maxLines: 2,
                        ),
          
                        const SizedBox(height: 18),
          
                        // Action Buttons
                        // Sign Up Button
                        AppButton(
                          buttonName: "signup".tr,
                          buttonWidth: Get.width,
                          buttonColor: AppColors.PRIMARY_COLOR,
                          textColor: AppColors.WHITE_COLOR,
                          buttonRadius: BorderRadius.circular(16),
                          buttonHeight: 52,
                          onTap: () {
                            Get.toNamed(Routes.signUpScreen);
                          },
                        ),
          
                        const SizedBox(height: 12),
          
                        // Login Button
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.PRIMARY_COLOR.withOpacity(0.2),
                              width: 1.5,
                            ),
                          ),
                          child: AppButton(
                            buttonName: "login".tr,
                            buttonWidth: Get.width,
                            buttonColor: AppColors.WHITE_COLOR,
                            textColor: AppColors.PRIMARY_COLOR,
                            buttonRadius: BorderRadius.circular(16),
                            buttonHeight: 52,
                            onTap: () {
                              Get.toNamed(Routes.loginScreen);
                            },
                          ),
                        ),
          
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}