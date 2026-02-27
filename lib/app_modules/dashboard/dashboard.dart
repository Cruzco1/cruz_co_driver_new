import 'dart:io';

import 'package:dropper/app_modules/auth/model/auth_model.dart';
import 'package:dropper/app_modules/earning/view/earning_view.dart';
import 'package:dropper/app_modules/home/view/home_view.dart';
import 'package:dropper/app_modules/manifest/view/manifest_view.dart';
import 'package:dropper/app_modules/profile/view/profile_view.dart';

import '../../data/data_sources/remote/api_manager.dart';
import '../../data/services/auth_services.dart';
import '../../utils/app_imports/app_imports.dart';
import '../bank_detail_view/view/bank_detail_view.dart';
import '../home/controller/home_controller.dart';
import '../payments/controller/driver_payments_controller.dart';
import 'controller/dashboard_controller.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  _DashboardViewState createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final dashboardController = Get.put(DashboardController());
  final driverPaymentsController = Get.put(DriverPaymentsController());
  final homeController = Get.put(HomeController());

  int _currentIndex = 0;
  int index = 0;
  bool hasBankAccount = false; // Track if driver has bank account
  bool isCheckingBank = false; // Loading state only for earnings tab click

  DateTime? currentBackPressTime;

  // Dynamic tabs list that changes based on bank account status
  List<Widget> get _tabs => [
        HomeView(),
        const ManifestView(),
        hasBankAccount ? const EarningView() : BankDetailView(),
        const ProfileView(),
      ];

  Future<bool> onWillPop() async {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      appToastView(title: 'double_click_to_exit'.tr);
      return Future.value(false);
    } else {
      if (Platform.isAndroid) {
        SystemNavigator.pop();
      } else if (Platform.isIOS) {
        exit(0);
      }
      return Future.value(false);
    }
  }

  @override
  void initState() {
    super.initState();
    index = Get.arguments['index'];
    _currentIndex = index;
    
    storageBox.listen(() {
      debugPrint('-------------- StorageBox Listen ----------');
      dashboardController.setOnline =
          storageBox.read(StorageConstants.onlineStatus) ?? false;
      debugPrint(
          '-------------- Online Status ${dashboardController.getOnline} ----------');
    });

    // Check bank account silently in background on init
    checkBankAccountSilent();
  }

  /// Silent check - doesn't show loading UI
  Future<void> checkBankAccountSilent() async {
    try {
      var response = await ApiManager()
          .requestAPI(ApiConstant.onboarding_url, method: APIMethod.get);
      
      debugPrint('Bank Account Check Response: $response');
      
      var jsonData = jsonDecode(response.toString());

      if (jsonData['status'] == true) {
        List bankAccounts = jsonData['bank_accounts'] ?? [];
        
        setState(() {
          hasBankAccount = bankAccounts.isNotEmpty;
        });

        debugPrint('Has Bank Account: $hasBankAccount (${bankAccounts.length} accounts found)');
        
        if (hasBankAccount) {
          debugPrint('✅ Driver has ${bankAccounts.length} bank account(s)');
          storageBox.write('has_bank_account', true);
        } else {
          debugPrint('⚠️ No bank accounts found');
          storageBox.write('has_bank_account', false);
        }
      } else {
        setState(() {
          hasBankAccount = false;
        });
        storageBox.write('has_bank_account', false);
        debugPrint('⚠️ API returned false status');
      }
    } catch (e) {
      debugPrint('❌ Error checking bank account: $e');
      setState(() {
        hasBankAccount = false;
      });
      storageBox.write('has_bank_account', false);
    }
  }

  /// Check with loading indicator - only for earnings tab
  Future<void> checkBankAccountWithLoading() async {
    setState(() {
      isCheckingBank = true;
    });

    try {
      var response = await ApiManager()
          .requestAPI(ApiConstant.onboarding_url, method: APIMethod.get);
      
      debugPrint('Bank Account Check Response: $response');
      
      var jsonData = jsonDecode(response.toString());

      if (jsonData['status'] == true) {
        List bankAccounts = jsonData['bank_accounts'] ?? [];
        
        setState(() {
          hasBankAccount = bankAccounts.isNotEmpty;
          isCheckingBank = false;
        });

        debugPrint('Has Bank Account: $hasBankAccount (${bankAccounts.length} accounts found)');
        
        if (hasBankAccount) {
          debugPrint('✅ Driver has ${bankAccounts.length} bank account(s)');
          storageBox.write('has_bank_account', true);
        } else {
          debugPrint('⚠️ No bank accounts found');
          storageBox.write('has_bank_account', false);
        }
      } else {
        setState(() {
          hasBankAccount = false;
          isCheckingBank = false;
        });
        storageBox.write('has_bank_account', false);
        debugPrint('⚠️ API returned false status');
      }
    } catch (e) {
      debugPrint('❌ Error checking bank account: $e');
      setState(() {
        hasBankAccount = false;
        isCheckingBank = false;
      });
      storageBox.write('has_bank_account', false);
    }
  }
  
  /// Public method to refresh bank status (call after bank setup)
  void refreshBankStatus() {
    checkBankAccountSilent();
  }

  void _onTabTapped(int index) {
    // If trying to access Earnings tab (index 2)
    if (index == 2) {
      // Show loading and re-check bank status before switching
      checkBankAccountWithLoading().then((_) {
        setState(() {
          _currentIndex = index;
        });
      });
      return;
    }

    // For other tabs, just switch normally
    setState(() {
      _currentIndex = index;
      if (index == 1) {
        // When switching to Manifest tab
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      body: WillPopScope(
        onWillPop: onWillPop,
        child: Stack(
          children: [
            _tabs[_currentIndex],
            // Show loading overlay only when checking bank for earnings tab
            if (isCheckingBank)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: AppColors.PRIMARY_COLOR,
                      ),
                      SizedBox(height: 16),
                      AppText(
                        text: 'Checking bank account status...',
                        size: 14,
                        color: AppColors.WHITE_COLOR,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedIconTheme: IconThemeData(color: AppColors.PRIMARY_COLOR),
        unselectedIconTheme: IconThemeData(color: AppColors.GRAY),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).cardColor,
        currentIndex: _currentIndex,
        selectedItemColor:
            Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.DARK_BG_COLOR,
        unselectedItemColor: AppColors.GRAY.withOpacity(0.5),
        showUnselectedLabels: true,
        onTap: _onTabTapped,
        items: [
          // Home Tab
          BottomNavigationBarItem(
            icon: SizedBox(
              height: 30,
              width: 30,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SvgPicture.asset(
                  AppImages.homeSvg,
                  color: Get.isDarkMode
                      ? AppColors.WHITE_COLOR
                      : AppColors.PRIMARY_COLOR,
                ),
              ),
            ),
            label: 'home'.tr,
          ),
          // Manifest Tab
          BottomNavigationBarItem(
            icon: SizedBox(
              height: 30,
              width: 30,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SvgPicture.asset(
                  AppImages.orderSvg,
                  color: Get.isDarkMode
                      ? AppColors.WHITE_COLOR
                      : AppColors.PRIMARY_COLOR,
                ),
              ),
            ),
            label: 'manifest'.tr,
          ),
          // Earnings Tab - Shows different label based on bank status
          BottomNavigationBarItem(
            icon: SizedBox(
              height: 30,
              width: 30,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Stack(
                  children: [
                    SvgPicture.asset(
                      AppImages.earningSvg,
                      color: Get.isDarkMode
                          ? AppColors.WHITE_COLOR
                          : AppColors.PRIMARY_COLOR,
                    ),
                    // Show indicator if no bank account
                    if (!hasBankAccount)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            label: hasBankAccount ? 'earnings'.tr : 'earnings'.tr,
          ),
          // Profile Tab
          BottomNavigationBarItem(
            icon: SizedBox(
              height: 30,
              width: 30,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SvgPicture.asset(
                  AppImages.personSvg,
                  color: Get.isDarkMode
                      ? AppColors.WHITE_COLOR
                      : AppColors.PRIMARY_COLOR,
                ),
              ),
            ),
            label: 'profile'.tr,
          ),
        ],
      ),
    );
  }
}

Widget sheetRow(BuildContext context, icon, String lable) {
  return lable == ''
      ? SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.symmetric(vertical: 13),
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
                height: MediaQuery.of(context).size.height * .03,
                color: AppColors.BLACK,
              ),
              SizedBox(
                width: Get.width * .05,
              ),
              AppText(
                text: lable,
                size: AppDimensions.FONT_SIZE_16,
                fontWeight: FontWeights.medium,
                color: AppColors.BLACK,
              ),
              const Spacer(
                flex: 15,
              ),
            ],
          ),
        );
}