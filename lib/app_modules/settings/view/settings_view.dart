import 'package:firebase_auth/firebase_auth.dart';

import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../data/data_sources/remote/api_manager.dart';
import '../../../data/services/auth_services.dart';
import '../../../utils/Widgets/warning_bottomsheet.dart';
import '../../../utils/app_imports/app_imports.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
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

  var isLoading = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(
            text: 'settings'.tr,
            size: 20,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).textTheme.bodyMedium?.color),
        centerTitle: true,
        elevation: 0,
        leading: BackButton(
          color: AppColors.WHITE_COLOR,
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // General Settings Section
              _buildSectionHeader(context, 'general'.tr),
              vSizedBox(height: 8.0),
              _buildSettingsCard(context, [
                // Theme
                ListTile(
                  leading: Container(
                    // padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Theme.of(context).primaryColor
                          : AppColors.PRIMARY_COLOR.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Get.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.WHITE_COLOR
                          : Theme.of(context).primaryColor,
                    ),
                  ),
                  title: AppText(
                    text: Get.isDarkMode ? 'light_theme'.tr : 'dark_theme'.tr,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                  ),
                  subtitle: AppText(
                    text: Get.isDarkMode
                        ? 'switch_to_light'.tr
                        : 'switch_to_dark'.tr,
                    size: 12,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                  trailing: Switch(
                    value: Get.isDarkMode,
                    activeColor: AppColors.WHITE_COLOR,
                    onChanged: (value) {
                      // Change the theme mode
                      if (value) {
                        Get.changeThemeMode(ThemeMode.dark);
                        // Save the theme preference to storage
                        storageBox.write('isDarkMode', true);
                      } else {
                        Get.changeThemeMode(ThemeMode.light);
                        // Save the theme preference to storage
                        storageBox.write('isDarkMode', false);
                      }
                      setState(() {}); // Force rebuild
                      appToastView(
                          title: value
                              ? 'Switched to Dark Theme'
                              : 'Switched to Light Theme');
                    },
                  ),
                ),
                // Divider(
                // ListTile(
                //   leading: Container(
                //     // padding: const EdgeInsets.all(8),
                //     decoration: BoxDecoration(
                //       color: Theme.of(context).brightness == Brightness.dark
                //           ? Theme.of(context).primaryColor
                //           : AppColors.PRIMARY_COLOR.withOpacity(0.1),
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //     child: SvgPicture.asset(
                //       AppImages.languageSvg,
                //       height: 24,
                //       colorFilter: ColorFilter.mode(
                //         Theme.of(context).brightness == Brightness.dark
                //             ? AppColors.WHITE_COLOR
                //             : Theme.of(context).primaryColor,
                //         BlendMode.srcIn,
                //       ),
                //     ),
                //   ),
                //   title: AppText(
                //     text: 'language'.tr,
                //     fontWeight: FontWeight.w500,
                //     color: Theme.of(context).textTheme.titleLarge?.color,
                //   ),
                //   subtitle: AppText(
                //     text: Get.locale?.languageCode == 'en'
                //         ? 'English'
                //         : 'Français',
                //     size: 12,
                //     color: Theme.of(context).textTheme.bodySmall?.color,
                //   ),
                //   trailing: Icon(
                //     Icons.arrow_forward_ios,
                //     size: 16,
                //     color: Theme.of(context).brightness == Brightness.dark
                //         ? AppColors.WHITE_COLOR.withOpacity(0.7)
                //         : Theme.of(context).textTheme.bodySmall?.color,
                //   ),
                //   onTap: () {
                //     _showLanguageBottomSheet(context);
                //   },
                // ),
              ]),

              vSizedBox(height: 24.0),

              // Account Settings
              _buildSectionHeader(context, 'account'.tr),
              vSizedBox(height: 8.0),
              _buildSettingsCard(context, [
                ListTile(
                  onTap: () {
                    Get.bottomSheet(warningBottomSheet(
                      title: 'sure_to_deleteAccount'.tr,
                      isDescription: false,
                      confirmTap: () async {
                        await deleteUserAccount();
                        // await storageBox.remove(StorageConstants.loggedInData);
                        // AuthService.instance.clearAuth();
                        // UserData.instance.userData = null;
                        // await FirebaseAuth.instance.signOut();
                        // Get.offAllNamed(Routes.mainAuthScreen);
                      },
                      cancelTap: () {
                        Get.back();
                      },
                    ));

                    // customSnackBar(title: 'Delete Profile Working');
                  },
                  leading: SvgPicture.asset(
                    AppImages.deleteProfile,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).brightness == Brightness.dark
                          ? AppColors.WHITE_COLOR
                          : Theme.of(context).primaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: AppText(
                    text: 'deleteAccount'.tr,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.WHITE_COLOR.withOpacity(0.7)
                        : Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                )
              ]),
              vSizedBox(height: 24.0),

              // App Info
              _buildSectionHeader(context, 'app_info'.tr),
              vSizedBox(height: 8.0),
              _buildSettingsCard(context, [
                ListTile(
                  title: AppText(
                    text: 'version'.tr,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                  ),
                  trailing: AppText(
                    text: '1.0.0',
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
              ]),

              vSizedBox(height: 40.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: AppText(
        text: title.toUpperCase(),
        size: 12,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).textTheme.titleLarge?.color,
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context, List<Widget> children) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: children,
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext bc) {
        return SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text: 'choose_language'.tr,
                        fontWeight: FontWeight.bold,
                        size: 18,
                        color: Theme.of(context).textTheme.titleLarge?.color,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Get.locale?.languageCode == 'en'
                            ? AppColors.PRIMARY_COLOR
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://via.placeholder.com/150?text=EN'),
                    ),
                  ),
                  title: AppText(
                    text: 'English',
                    size: 16,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                  ),
                  trailing: Get.locale?.languageCode == 'en'
                      ? Icon(Icons.check, color: AppColors.PRIMARY_COLOR)
                      : null,
                  onTap: () {
                    langController.changeLanguage('en', 'US');
                    Navigator.pop(context);
                    setState(() {});
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Get.locale?.languageCode == 'fr'
                            ? AppColors.PRIMARY_COLOR
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://via.placeholder.com/150?text=FR'),
                    ),
                  ),
                  title: AppText(
                    text: 'Français',
                    size: 16,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                  ),
                  trailing: Get.locale?.languageCode == 'fr'
                      ? Icon(Icons.check, color: AppColors.PRIMARY_COLOR)
                      : null,
                  onTap: () {
                    langController.changeLanguage('fr', 'FR');
                    Navigator.pop(context);
                    setState(() {});
                  },
                ),
                vSizedBox(height: 20.0),
              ],
            ),
          ),
        );
      },
    );
  }
}
