import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropper/app_modules/profile/view/update_profile/verify_email.dart';
import 'package:dropper/app_modules/profile/view/update_profile/verify_phone_number.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dio/dio.dart' as dio;

import '../../../Utils/Loader/app_loader.dart';
import '../../../Utils/app_imports/app_imports.dart';
import '../../../data/Repository/auth_repo.dart';
import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../auth/model/auth_model.dart';
import '../../auth/widgets/pick_image_widget.dart';

class PersonalInfo extends StatefulWidget {
  const PersonalInfo({super.key});

  @override
  State<PersonalInfo> createState() => _PersonalInfoState();
}

class _PersonalInfoState extends State<PersonalInfo> {
  final authController = Get.put(AuthController());

  // Controllers for editable fields
  late TextEditingController firstNameController;
  late TextEditingController middleNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current data
    firstNameController =
        TextEditingController(text: AuthService.instance.driverFirstName ?? '');
    middleNameController = TextEditingController(
        text: AuthService.instance.driverMiddleName ?? '');
    lastNameController =
        TextEditingController(text: AuthService.instance.driverLastName ?? '');
    emailController =
        TextEditingController(text: AuthService.instance.driverEmail ?? '');
    phoneController =
        TextEditingController(text: AuthService.instance.driverPhone ?? '');
  }

  @override
  void dispose() {
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> updateProfile() async {
    debugPrint(
        '=========================Update Profile=========================');

    authController.isLoading(true);

    try {
      // Validate required fields
      if (firstNameController.text.trim().isEmpty) {
        customSnackBar(title: 'First name is required');
        authController.isLoading(false);
        return;
      }

      if (lastNameController.text.trim().isEmpty) {
        customSnackBar(title: 'Last name is required');
        authController.isLoading(false);
        return;
      }

      // Create FormData
      dio.FormData data = dio.FormData.fromMap({
        'first_name': firstNameController.text.trim(),
        'middle_name': middleNameController.text.trim(),
        'last_name': lastNameController.text.trim(),
      });

      // Add image if it's been changed
      if (authController.userProfileImage.value.contains('cache')) {
        File imageFile = File(authController.userProfileImage.value);

        if (await imageFile.exists()) {
          debugPrint('Image path: ${authController.userProfileImage.value}');
          debugPrint('Image file size: ${await imageFile.length()} bytes');

          data.files.add(MapEntry(
            'image',
            await dio.MultipartFile.fromFile(
              authController.userProfileImage.value,
            ),
          ));
        }
      }

      debugPrint('📦 FormData fields: ${data.fields}');
      debugPrint('📦 FormData files: ${data.files.length} file(s)');

      // Make API call
      dio.Response? response =
          await AuthRepository().addAdditionalInfoRepo(data);

      if (response == null) {
        customSnackBar(title: 'No response received from server');
        authController.isLoading(false);
        return;
      }

      debugPrint('✅ Response status: ${response.statusCode}');
      debugPrint('✅ Response data: ${response.data}');

      // Handle response
      Map<String, dynamic> jsonData;
      if (response.data is String) {
        jsonData = jsonDecode(response.data);
      } else if (response.data is Map<String, dynamic>) {
        jsonData = response.data;
      } else {
        debugPrint('Unexpected response type: ${response.data.runtimeType}');
        customSnackBar(title: 'Unexpected response format');
        authController.isLoading(false);
        return;
      }

      debugPrint('📋 Parsed JSON: $jsonData');

      // Check response status
      if (jsonData.containsKey('status_code')) {
        int statusCode = jsonData['status_code'] ?? 0;

        if (statusCode == 200) {
          try {
            // Update auth model
            final AuthModel authModel = AuthModel.fromJson(jsonData);
            AuthService.instance.clearAuth();
            AuthService.instance.setAuthModel(authModel);
            // AuthService.instance.authModel.data.

            debugPrint('✅ Auth model updated successfully');
            debugPrint('🔐 New token: ${AuthService.instance.userToken}');

            customSnackBar(
              title: 'Profile updated successfully',
            );

            setState(() {
              isEditing = false;
            });

            // Refresh controllers with new data
            firstNameController.text =
                AuthService.instance.driverFirstName ?? '';
            middleNameController.text =
                AuthService.instance.driverMiddleName ?? '';
            lastNameController.text = AuthService.instance.driverLastName ?? '';
            emailController.text = AuthService.instance.driverEmail ?? '';
            phoneController.text = AuthService.instance.driverPhone ?? '';
          } catch (e) {
            debugPrint('Error updating auth model: $e');
            customSnackBar(title: 'Profile updated but failed to save locally');
          }
        } else {
          String errorMessage =
              jsonData['message']?.toString() ?? 'Unknown error occurred';
          customSnackBar(title: errorMessage);
          debugPrint('❌ API Error ($statusCode): $errorMessage');
        }
      } else {
        customSnackBar(title: 'Invalid response format');
        debugPrint('❌ Response missing status_code field');
      }
    } on dio.DioException catch (dioError) {
      debugPrint('🚨 Dio Error: ${dioError.type}');
      debugPrint('🚨 Dio Message: ${dioError.message}');
      debugPrint('🚨 Dio Response: ${dioError.response?.data}');

      if (dioError.response != null) {
        int statusCode = dioError.response!.statusCode ?? 0;

        if (statusCode == 422) {
          var errorData = dioError.response!.data;
          if (errorData is Map && errorData.containsKey('message')) {
            customSnackBar(title: errorData['message'].toString());
          } else {
            customSnackBar(
                title: 'Validation failed. Please check your inputs.');
          }
        } else if (statusCode >= 500) {
          customSnackBar(title: 'Server error. Please try again later.');
        } else {
          customSnackBar(title: 'Request failed. Please try again.');
        }
      } else {
        customSnackBar(title: 'Network error. Please check your connection.');
      }
    } catch (e) {
      debugPrint('🚨 Unexpected Error: $e');
      debugPrint('🚨 Error Type: ${e.runtimeType}');
  //    customSnackBar(title: 'An unexpected error occurred');
    } finally {
      authController.isLoading(false);
    }
  }

  void cancelEditing() {
    setState(() {
      isEditing = false;
      // Reset controllers to original values
      firstNameController.text = AuthService.instance.driverFirstName ?? '';
      middleNameController.text = AuthService.instance.driverMiddleName ?? '';
      lastNameController.text = AuthService.instance.driverLastName ?? '';
      emailController.text = AuthService.instance.driverEmail ?? '';
      phoneController.text = AuthService.instance.driverPhone ?? '';

      // Reset image if it was changed
      authController.userProfileImage.value =
          AuthService.instance.driverImage ?? '';
    });
  }

  // Safe image URL builder
  String _buildImageUrl() {
    try {
      final driverImage = AuthService.instance.driverImage ?? '';
      if (driverImage.isEmpty) return '';

      // Agar already full URL hai
      if (driverImage.startsWith('http://') ||
          driverImage.startsWith('https://')) {
        return driverImage;
      }

      // Base URL ke saath combine karo
      return '${ApiConstant.imageBaseUrl}$driverImage';
    } catch (e) {
      debugPrint('Error building image URL: $e');
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Obx(() => authController.isLoading.isTrue
            ? customLoader(AppColors.PRIMARY_COLOR)
            : Column(
                children: [
                  PrimaryAppBar(
                    title: "personalInformation".tr,
                    isImage: false,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: AppPaddings.defaultPadding,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            vSizedBox(),
                            // Profile Image - FIXED VERSION
                            Align(
                              alignment: Alignment.center,
                              child: Stack(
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
                                    child: Obx(() {
                                      // Agar local file hai (newly picked)
                                      if (authController.userProfileImage.value
                                          .contains('cache')) {
                                        return ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(60),
                                          child: Image.file(
                                            File(authController
                                                .userProfileImage.value),
                                            height: 120,
                                            width: 120,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              debugPrint(
                                                  'Error loading local image: $error');
                                              return _buildPlaceholder();
                                            },
                                          ),
                                        );
                                      }

                                      // Network image ke liye
                                      final imageUrl = _buildImageUrl();

                                      if (imageUrl.isEmpty) {
                                        return _buildPlaceholder();
                                      }

                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(60),
                                        child: CachedNetworkImage(
                                          imageUrl: imageUrl,
                                          height: 120,
                                          width: 120,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              customLoader(Colors.white),
                                          errorWidget: (context, url, error) {
                                            debugPrint(
                                                'CachedNetworkImage error: $error');
                                            debugPrint('Failed URL: $url');
                                            return _buildPlaceholder();
                                          },
                                        ),
                                      );
                                    }),
                                  ),
                                  Positioned(
                                    right: 0,
                                    bottom: 0,
                                    child: GestureDetector(
                                      onTap: () {
                                        Get.bottomSheet(pickImageWidget(
                                          onGalleryTap: () async {
                                            var image = await authController
                                                .pickImage(false);
                                            if (image != '') {
                                              authController.userProfileImage
                                                  .value = image;
                                            }
                                            Get.back();
                                          },
                                          onCameraTap: () async {
                                            var image = await authController
                                                .pickImage(true);
                                            if (image != '') {
                                              authController.userProfileImage
                                                  .value = image;
                                            }
                                            Get.back();
                                          },
                                        ));
                                      },
                                      child: Opacity(
                                        opacity: isEditing ? 1.0 : 0.5,
                                        child: CircleAvatar(
                                          radius: 12,
                                          backgroundColor:
                                              AppColors.WHITE_COLOR,
                                          child: CircleAvatar(
                                            radius: 10,
                                            backgroundColor:
                                                AppColors.PRIMARY_COLOR,
                                            child: Icon(
                                              Icons.camera_alt_outlined,
                                              size: 14,
                                              color: AppColors.WHITE_COLOR,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            vSizedBox(height: Get.height * 0.04),

                            // First Name
                            headingSubtitle(
                              text: "first_legal_name".tr,
                              controller: firstNameController,
                              fontSize: AppDimensions.FONT_SIZE_16,
                              hint: "Enter first name",
                              isEnabled: isEditing,
                              isSuffix: false,
                            ),
                            vSizedBox(height: 10),

                            // Middle Name
                            headingSubtitle(
                              text: "middle_legal_name".tr,
                              controller: middleNameController,
                              fontSize: AppDimensions.FONT_SIZE_16,
                              hint: "Enter middle name",
                              isEnabled: isEditing,
                              isSuffix: false,
                            ),
                            vSizedBox(height: 10),

                            // Last Name
                            headingSubtitle(
                              text: "last_legal_name".tr,
                              controller: lastNameController,
                              fontSize: AppDimensions.FONT_SIZE_16,
                              hint: "Enter last name",
                              isEnabled: isEditing,
                              isSuffix: false,
                            ),
                            vSizedBox(height: 10),

                            // Email (Always non-editable with navigation)
                            headingSubtitle(
                              text: "email".tr,
                              controller: emailController,
                              fontSize: AppDimensions.FONT_SIZE_16,
                              isEnabled: false,
                              isSuffix: true,
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VerifyEmailScreen(
                                        email:
                                            AuthService.instance.driverEmail ??
                                                '',
                                      ),
                                    ),
                                  );
                                },
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColors.BLACK.withAlpha(80),
                                  size: 18,
                                ),
                              ),
                            ),
                            vSizedBox(height: 10),

                            // Phone Number (Always non-editable with navigation)
                            headingSubtitle(
                              text: "phoneNumber".tr,
                              controller: phoneController,
                              fontSize: AppDimensions.FONT_SIZE_16,
                              isEnabled: false,
                              isSuffix: true,
                              suffixIcon: GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        VerifyPhoneNumberScreen(
                                      phoneNumber:
                                          AuthService.instance.driverPhone ??
                                              '',
                                    ),
                                  ),
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColors.BLACK.withAlpha(80),
                                  size: 18,
                                ),
                              ),
                            ),

                            // Update Button
                            vSizedBox(height: Get.height * 0.04),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: cancelEditing,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.WHITE_COLOR,
                                      foregroundColor: AppColors.PRIMARY_COLOR,
                                      side: BorderSide(
                                        color: AppColors.PRIMARY_COLOR,
                                      ),
                                      padding:
                                          EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            AppBorderRadius.BORDER_RADIUS_10,
                                      ),
                                    ),
                                    child: AppText(
                                      text: "cancel".tr,
                                      size: AppDimensions.FONT_SIZE_16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.PRIMARY_COLOR,
                                    ),
                                  ),
                                ),
                                hSizedBox(width: 16),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      await updateProfile();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.PRIMARY_COLOR,
                                      padding:
                                          EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            AppBorderRadius.BORDER_RADIUS_10,
                                      ),
                                    ),
                                    child: AppText(
                                      text: "update".tr,
                                      size: AppDimensions.FONT_SIZE_16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.WHITE_COLOR,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            vSizedBox(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )),
      ),
    );
  }

  // Placeholder widget for image errors
  Widget _buildPlaceholder() {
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
        color: Colors.grey,
      ),
    );
  }
}
