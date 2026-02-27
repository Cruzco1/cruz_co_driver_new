import 'package:dropper/app_modules/help/view/help_view.dart';
import 'package:dropper/app_modules/my_statistics/view/my_statistics_view.dart';
import 'package:dropper/app_modules/payment_history/view/earning_history.dart';
import 'package:dropper/app_modules/personal_info/view/personal_info_screen.dart';
import 'package:dropper/app_modules/profile/view/vehicle_detail.dart';
import 'package:dropper/app_modules/ride_history/view/ride_history_view.dart';
import 'package:dropper/app_modules/settings/view/settings_view.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/utils/loader/app_loader.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../data/data_sources/remote/api_manager.dart';
import '../../../utils/Widgets/warning_bottomsheet.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../bank_detail_view/view/bank_detail_view.dart';
//import '../../../utils/localization/localization_controller.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: AppText(
      //     text: 'profile'.tr,
      //     size: 20,
      //     fontWeight: FontWeight.w600,
      //   ),
      //   centerTitle: true,
      //   elevation: 0,
      //   backgroundColor: Theme.of(context).primaryColor,
      //   iconTheme: const IconThemeData(color: Colors.white),
      //   titleTextStyle: const TextStyle(color: Colors.white),
      // ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Banner with User Info
              Container(
                width: Get.width,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.black26
                          : Colors.black12,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.only(
                    left: 20.0, right: 20.0, bottom: 30.0),
                child: Column(
                  children: [
                    vSizedBox(height: 30.0),
                    // User Image with edit button
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 4,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(60),
                            child: Image.network(
                              ApiConstant.imageBaseUrl +
                                  AuthService.instance.driverImage!,
                              height: 120,
                              width: 120,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return customLoader(Colors.white);
                              },
                              fit: BoxFit.cover,
                              errorBuilder: (context, a, b) {
                                return Container(
                                  height: 120,
                                  width: 120,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white24,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              Get.to(() => PersonalInfo());
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                              child: SvgPicture.asset(
                                AppImages.editSvg,
                                height: 18,
                                colorFilter: ColorFilter.mode(
                                  AppColors.PRIMARY_COLOR,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    vSizedBox(height: 16.0),

                    // User Name
                    AppText(
                      color: Colors.white,
                      text: AuthService.instance.userName!,
                      size: 24,
                      fontWeight: FontWeight.w600,
                    ),
                    // const SizedBox(height: 4),

                    // Phone
                    // AppText(
                    //   color: Colors.white70,
                    //   text: 'Brooks',
                    //   size: 16,
                    // ),

                    // const SizedBox(height: 16),

                    // Edit Profile Button
                    // ElevatedButton.icon(
                    //   style: ElevatedButton.styleFrom(
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 24, vertical: 12),
                    //     backgroundColor: Colors.white,
                    //     foregroundColor: Theme.of(context).primaryColor,
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(25),
                    //     ),
                    //     elevation: 2,
                    //   ),
                    //   onPressed: () {
                    //     Get.to(() => PersonalInfo());
                    //   },
                    //   icon: SvgPicture.asset(
                    //     AppImages.editSvg,
                    //     height: 18,
                    //     colorFilter: ColorFilter.mode(
                    //       AppColors.PRIMARY_COLOR,
                    //       BlendMode.srcIn,
                    //     ),
                    //   ),
                    //   label: AppText(
                    //     text: 'edit_profile'.tr,
                    //     size: 14,
                    //     fontWeight: FontWeight.w600,
                    //     color: Theme.of(context).primaryColor,
                    //   ),
                    // ),
                  ],
                ),
              ),

              vSizedBox(height: 24.0), // Profile Options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    // Container(
                    //   padding: const EdgeInsets.all(4),
                    //   decoration: BoxDecoration(
                    //     color: Theme.of(context).brightness == Brightness.dark
                    //         ? Theme.of(context).primaryColor
                    //         : Theme.of(context).primaryColor.withOpacity(0.1),
                    //     borderRadius: BorderRadius.circular(6),
                    //   ),
                    //   child: SvgPicture.asset(
                    //     AppImages.personSvg,
                    //     height: 18,
                    //     colorFilter: ColorFilter.mode(
                    //       AppColors.PRIMARY_COLOR,
                    //       BlendMode.srcIn,
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(width: 8),
                    AppText(
                      text: 'my_account'.tr,
                      size: 18,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).textTheme.titleLarge?.color,
                    ),
                  ],
                ),
              ),
              vSizedBox(height: 16.0),
              // Profile Options List
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0.0),
                child: Card(
                  elevation: 0,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Theme.of(context).cardColor.withOpacity(0.8)
                      : Theme.of(context).cardColor,
                  // elevation:
                  //     Theme.of(context).brightness == Brightness.dark ? 3 : 2,
                  // shadowColor: Theme.of(context).brightness == Brightness.dark
                  //     ? Colors.black38
                  //     : Colors.black12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: Theme.of(context).dividerColor.withOpacity(0.05),
                      width: Theme.of(context).brightness == Brightness.dark
                          ? 0.5
                          : 0,
                    ),
                  ),
                  child: Column(
                    children: [
                      // My Rides / Orders
                      _buildProfileOption(
                        context,
                        image: AppImages.deliverySvg,
                        title: 'my_rides'.tr,
                        subtitle: 'view_order_history'.tr,
                        onTap: () {
                          Get.to(() => RideHistoryView());
                          // Navigate to orders history
                        },
                      ),

                      _buildProfileOption(
                        context,
                        image: AppImages.deliverySvg,
                        title: 'Vehicle Detail'.tr,
                        subtitle: 'View complete details of your vehicle here'.tr,
                        onTap: () {
                          Get.to(() => VehicleDetailScreen());
                          // Navigate to orders history
                        },
                      ),
                      Divider(
                        height: 1,
                        color: AppColors.GRAY.withAlpha(50),
                      ),

                      // Statistics
                      // _buildProfileOption(
                      //   context,
                      //   image: AppImages.statisticsSvg,
                      //   title: 'my_statistics'.tr,
                      //   subtitle: 'view_your_performance'.tr,
                      //   onTap: () {
                      //     Get.to(() => StatisticsView());
                      //     // Navigate to statistics
                      //   },
                      // ),
                      // Divider(
                      //   height: 1,
                      //   color: AppColors.GRAY.withAlpha(50),
                      // ),

                      // Payment Methods
                      _buildProfileOption(
                        context,
                        image: AppImages.walletSvg,
                        title: 'Bank Detail'.tr,
                        subtitle: 'manage_payment_options'.tr,
                        onTap: () {
                          Get.to(BankDetailView());
                          // Navigate to payment methods
                        },
                      ),
                      Divider(
                        height: 1,
                        color: AppColors.GRAY.withAlpha(50),
                      ),
                      // _buildProfileOption(
                      //   context,
                      //   image: AppImages.walletSvg,
                      //   title: 'earning_history'.tr,
                      //   subtitle: 'check_earning_history'.tr,
                      //   onTap: () {
                      //     Get.to(EarningHistoryScreen());
                      //     // Navigate to payment methods
                      //   },
                      // ),
                      Divider(
                        height: 1,
                        color: AppColors.GRAY.withAlpha(50),
                      ),

                      // FAQs
                    ],
                  ),
                ),
              ),

              vSizedBox(height: 24.0), // Preferences heading
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    // Container(
                    //   padding: const EdgeInsets.all(4),
                    //   decoration: BoxDecoration(
                    //     color: Theme.of(context).brightness == Brightness.dark
                    //         ? Theme.of(context).primaryColor
                    //         : Theme.of(context).primaryColor.withOpacity(0.1),
                    //     borderRadius: BorderRadius.circular(6),
                    //   ),
                    //   child: SvgPicture.asset(
                    //     AppImages.settingSvg,
                    //     height: 18,
                    //     colorFilter: ColorFilter.mode(
                    //       AppColors.PRIMARY_COLOR,
                    //       BlendMode.srcIn,
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(width: 8),
                    AppText(
                      text: 'preferences'.tr,
                      size: 18,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).textTheme.titleLarge?.color,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Settings Option
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0.0),
                child: Card(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Theme.of(context).cardColor.withOpacity(0.8)
                        : Theme.of(context).cardColor,
                    elevation: 0,
                    // elevation:
                    //     Theme.of(context).brightness == Brightness.dark ? 3 : 2,
                    // shadowColor: Theme.of(context).brightness == Brightness.dark
                    //     ? Colors.black38
                    //     : Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: Theme.of(context).dividerColor.withOpacity(0.05),
                        width: Theme.of(context).brightness == Brightness.dark
                            ? 0.5
                            : 0,
                      ),
                    ),
                    child: Column(children: [
                      _buildProfileOption(
                        context,
                        image: AppImages.settingSvg,
                        title: 'settings'.tr,
                        subtitle: 'app_preferences'.tr,
                        onTap: () {
                          Get.to(() => const SettingsView());
                        },
                      ),
                      Divider(
                        height: 1,
                        color: AppColors.GRAY.withAlpha(50),
                      ),
                      _buildProfileOption(
                        context,
                        image: AppImages.faqSvg,
                        title: 'Contact_Us'.tr,
                        subtitle: 'contact_us_des'.tr,
                        onTap: () {
                          Get.to(() => HelpView());
                        },
                      ),
                      Divider(
                        height: 1,
                        color: AppColors.GRAY.withAlpha(50),
                      ),

                      // Rate App
                      // _buildProfileOption(
                      //   context,
                      //   image: AppImages.ratingSvg,
                      //   title: 'rate_app'.tr,
                      //   subtitle: 'rate_our_app'.tr,
                      //   onTap: () {
                      //     //Get.to(()=>HelpView());
                      //     // Get.toNamed(Routes.driverAddressScreen);
                      //     // Get.to(() => FoodCompleteOrder());
                      //     // launchUrl(
                      //     //     Uri.parse('https://play.google.com/store/apps'));
                      //   },
                      // ),
                      Divider(
                        height: 1,
                        color: AppColors.GRAY.withAlpha(50),
                      ),
                    ])),
              ),

              // const SizedBox(height: 30),
              _buildSettingsCard(context, [
                // Logout
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Theme.of(context).primaryColor
                          : AppColors.PRIMARY_COLOR.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SvgPicture.asset(
                      AppImages.logoutSvg,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        Theme.of(context).brightness == Brightness.dark
                            ? AppColors.WHITE_COLOR
                            : Theme.of(context).primaryColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  title: AppText(
                    text: 'logout'.tr,
                    fontWeight: FontWeight.w500,
                  ),
                  subtitle: AppText(
                    text: 'logout_description'.tr,
                    size: 12,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                  onTap: () {
                    Get.bottomSheet(warningBottomSheet(
                      title: 'sure_to_logout'.tr,
                      isDescription: false,
                      confirmTap: () async {
                        await storageBox.remove(StorageConstants.loggedInData);
                        AuthService.instance.clearAuth();
                        UserData.instance.userData = null;
                        await FirebaseAuth.instance.signOut();
                        Get.offAllNamed(Routes.mainAuthScreen);
                      },
                      cancelTap: () {
                        Get.back();
                      },
                    ));
                  },
                ),
              ]),
              // Obx(
              //   () => isLoading.value
              //       ? Center(child: customLoader(AppColors.PRIMARY_COLOR))
              //       : _buildSettingsCard(context, [
              //           // Logout
              //           ListTile(
              //             leading: Container(

              //               padding: const EdgeInsets.all(8),
              //               decoration: BoxDecoration(
              //                 color: Theme.of(context).brightness ==
              //                         Brightness.dark
              //                     ? Theme.of(context).primaryColor
              //                     : AppColors.PRIMARY_COLOR.withOpacity(0.1),
              //                 borderRadius: BorderRadius.circular(8),
              //               ),
              //               child: SvgPicture.asset(
              //                 AppImages.logoutSvg,
              //                 height: 24,
              //                 colorFilter: ColorFilter.mode(
              //                   Theme.of(context).brightness == Brightness.dark
              //                       ? AppColors.WHITE_COLOR
              //                       : Theme.of(context).primaryColor,
              //                   BlendMode.srcIn,
              //                 ),
              //               ),
              //             ),
              //             title: AppText(
              //               text: 'Delete Account'.tr,
              //               fontWeight: FontWeight.w500,
              //             ),
              //             subtitle: AppText(
              //               text: 'logout_description'.tr,
              //               size: 12,
              //               color: Theme.of(context).textTheme.bodySmall?.color,
              //             ),
              //             onTap: () {
              //               Get.bottomSheet(warningBottomSheet(
              //                 title: 'sure_to_logout'.tr,
              //                 isDescription: false,
              //                 confirmTap: () async {
              //                   await deleteUserAccount();
              //                   // await storageBox.remove(StorageConstants.loggedInData);
              //                   // AuthService.instance.clearAuth();
              //                   // UserData.instance.userData = null;
              //                   // await FirebaseAuth.instance.signOut();
              //                   // Get.offAllNamed(Routes.mainAuthScreen);
              //                 },
              //                 cancelTap: () {
              //                   Get.back();
              //                 },
              //               ));
              //             },
              //           ),
              //         ]),
              // )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context, List<Widget> children) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: children,
    );
  }

  Widget _buildProfileOption(
    BuildContext context, {
    required String image,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      leading: Container(
        width: 40,
        height: 40,
        padding: AppPaddings.defaultPadding8,
        decoration: BoxDecoration(
          color: isDarkMode
              ? Theme.of(context).primaryColor
              : Theme.of(context).primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: SvgPicture.asset(
          image,
          // height: 18,
          colorFilter: ColorFilter.mode(
            isDarkMode ? AppColors.WHITE_COLOR : Theme.of(context).primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
      title: AppText(
        text: title,
        fontWeight: FontWeight.w500,
        size: 16,
        color: Theme.of(context).textTheme.titleLarge?.color,
      ),
      subtitle: AppText(
        text: subtitle,
        size: 12,
        color: Theme.of(context).textTheme.bodySmall?.color,
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.WHITE_COLOR.withOpacity(0.7)
            : Theme.of(context).textTheme.bodySmall?.color,
      ),
      onTap: onTap,
    );
  }
}

var isLoading = false.obs;
deleteUserAccount() async {
  // debugPrint(
  //     '=========================Delete user account ${LoggedInUserData.instance.userData!.id.toString()}========================');
  isLoading(true);
  try {
    var response = await ApiManager()
        .requestAPI(ApiConstant.delete_account_url, method: APIMethod.get);
    var jsonData = jsonDecode(response.toString());

    debugPrint('response from controller $response');

    if (response != null) {
      if (jsonData['status_code'] == 200) {
        await storageBox.remove(StorageConstants.loggedInData);
        await storageBox.remove(StorageConstants.loggedInData);
        AuthService.instance.clearAuth();
        UserData.instance.userData = null;
        await FirebaseAuth.instance.signOut();
        Get.offAllNamed(Routes.mainAuthScreen);
        isLoading(false);
      } else {
        isLoading(false);
        appToastView(title: jsonData['message'].toString());
      }
    } else {
      isLoading(false);
    }
  } catch (e) {
    isLoading(false);
  }
}
