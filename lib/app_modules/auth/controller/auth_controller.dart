import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dropper/app_modules/auth/forgot_password/view/new_password.dart';
import 'package:dropper/app_modules/auth/model/auth_model.dart';
import 'package:dropper/app_modules/personal_info/model/driver_profile_model.dart';
import 'package:dropper/app_modules/personal_info/view/personal_info_screen.dart';
import 'package:dropper/app_modules/profile/view/update_profile/update_email.dart';
import 'package:dropper/app_modules/profile/view/update_profile/update_phone_number.dart';
import 'package:dropper/data/Repository/auth_repo.dart';
import 'package:dropper/data/data_sources/remote/api_manager.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/utils/Enums/enums.dart';
import 'package:dropper/utils/loader/app_loader.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:image_picker/image_picker.dart';

import '../../../Utils/app_imports/app_imports.dart';
import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../bank_detail_view/controller/bank_controller.dart';
import '../forgot_password/view/forget_password_num.dart';
import '../model/get_vehicle_response.dart';

class AuthController extends GetxController
    with GetSingleTickerProviderStateMixin {
  // late TabController tabController;

  // ///Tab Controller index changes
  // final _tabIndex = 0.obs;
  // set setTab(value) => _tabIndex.value = value;
  // get getTab => _tabIndex.value;sendOtp
  //
  // void updateTab(int newIndex) {
  //   tabController!.animateTo(
  //     newIndex,
  //     duration:
  //     const Duration(milliseconds: 300), // Optional animation duration
  //   );
  //   debugPrint("$newIndex hello ");
  //   update();
  // }
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController middleNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController loginEmailControler = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController vehicleNumberController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController aptPoBoxController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  TextEditingController pinController = TextEditingController();

  var driverLat = 0.0.obs;
  var driverLong = 0.0.obs;

  /// Set Password
  /////////showPassword
  final _showPassword = true.obs;

  set setShowPassword(value) => _showPassword.value = value;

  get getShowPassword => _showPassword.value;

  final _number = ''.obs;

  set setNumber(value) => _number.value = value;

  get getNumber => _number.value;

//////////////////confirmPassword
  final _showConfirmPassword = true.obs;

  set setShowConfirmPassword(value) => _showConfirmPassword.value = value;

  get getShowConfirmPassword => _showConfirmPassword.value;

  ///otp
  final _otp = ''.obs;

  set setOtp(value) => _otp.value = value;

  get getOtp => _otp.value;

  ///Select Profile image
  final _imagePath = ''.obs;

  set setImagePath(value) => _imagePath.value = value;

  get getImagePath => _imagePath.value;

  ///font license
  final _frontLicensePath = ''.obs;

  set setFontLicensePath(value) => _frontLicensePath.value = value;

  get getFontLicensePath => _frontLicensePath.value;

  ///back license
  final _backLicensePath = ''.obs;

  set setBackLicensePath(value) => _backLicensePath.value = value;

  get getBackLicensePath => _backLicensePath.value;

  ///show driver widget
  final _showDrivingLicense = true.obs;

  set setShowDrivingLicense(value) => _showDrivingLicense.value = value;

  get getShowDrivingLicense => _showDrivingLicense.value;

  bool isPhoneNumberValid({required String phoneNumber}) {
    // Remove any leading or trailing whitespace
    phoneNumber = phoneNumber.trim();

    // Check if the phone number starts with '+'
    if (phoneNumber.startsWith('+')) {
      // Remove the '+' character
      phoneNumber = phoneNumber.substring(1);

      // Check if the remaining characters are all numeric
      if (phoneNumber.isEmpty || !phoneNumber.contains(RegExp(r'^[0-9]+$'))) {
        // If not all numeric, return false
        return false;
      }

      // If all conditions are met, the phone number is valid
      return true;
    }

    // If the phone number doesn't start with '+', or contains special characters, it's invalid
    return false;
  }

  var enterPhoneController = TextEditingController();
  var pinPutController = TextEditingController();
  PhoneNumber number = PhoneNumber(isoCode: 'US');

  // Store PhoneAuthCredential for later use in updatePhoneNumber
  PhoneAuthCredential? storedCredential;

  // var userPhone = ''.obs;
  //
  // updateUserPhone(String phone) {
  //   userPhone.value = phone;
  //   update();
  // }

  var loginObscureText = false.obs;

  loginUpdateObsecure() {
    loginObscureText.value = !loginObscureText.value;
    update();
  }

  var obscureText = false.obs;
  var obscureTextConf = false.obs;

  updateObsecure() {
    obscureText.value = !obscureText.value;
    update();
  }

  updateObsecureConfirmPassword() {
    obscureTextConf.value = !obscureTextConf.value;
    update();
  }

  removeImage(int index) {
    isLoading(true);
    vehicleImages.removeAt(index);
    isLoading(false);
  }

  var selectVehicle = 0.obs;

  var idFront = ''.obs;
  var idBack = ''.obs;
  var licenseFront = ''.obs;
  var licenseBack = ''.obs;
  var vehicleImages = [].obs;
  var profileImage = ''.obs;
  var userProfileImage = ''.obs;

  // var vehicleData = <GetVehicleData>[].obs;
  // var selectedVehicle = Rxn<GetVehicleData>();
  var selectVehicleModel = ''.obs;

  // getVehicles() async {
  //   debugPrint(
  //       '==========================Get vehicles=========================');
  //   isLoading(true);
  //   var response = await ApiManager()
  //       .requestAPi(ApiConstant.get_vehicle_url, method: APIMethod.get);
  //   var jsonData = jsonDecode(response.toString());
  //   debugPrint('response from controller $response');
  //   if (response != null) {
  //     if (jsonData["status"] == 200) {
  //       var data = getVehiclesResponseFromJson(response);
  //       selectVehicleModel.value = data.baseUrl.toString();
  //       vehicleData.value = data.data;
  //       isLoading(false);
  //       Get.toNamed(Routes.selectVehicle);
  //       update();
  //     } else {
  //       appToastView(title: jsonData['message'].toString());
  //       isLoading(false);
  //     }
  //   } else {
  //     isLoading(false);
  //   }
  // }

  Future<String> pickImage(bool isCamera) async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(
        source: isCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 80);

    if (pickedImage != null) {
      return pickedImage.path;
    } else {
      return '';
    }
  }

  var isLoading = false.obs;
  var otpLoading = false.obs;
  var isGoogleLoading = false.obs;

  var code = ''.obs;

  Timer? timer;
  var start = 60.obs;

  updateStart(int val) {
    start.value = val;
    update();
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    updateStart(60);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (start.value == 0) {
          timer.cancel();
          update();
        } else {
          start.value--;
        }
      },
    );
  }

  // sendOtp({bool resend = false}) async {
  //   try {
  //     otpLoading(true);
  //     debugPrint('sending to$userPhone');
  //     await FirebaseAuth.instance.verifyPhoneNumber(
  //         phoneNumber: userPhone.value,
  //         codeSent: (verificationId, resendToken) {
  //           otpLoading(false);
  //           appToastView(title: 'code_sent'.tr);
  //           code.value = verificationId;
  //           startTimer();
  //           if (resend) {
  //           } else {
  //             passwordController.clear();
  //             Get.toNamed(Routes.otpView);
  //           }
  //           update();
  //           debugPrint('code send');
  //         },
  //         verificationCompleted: (credential) {
  //           otpLoading(false);
  //           debugPrint('User verified');
  //         },
  //         verificationFailed: (e) {
  //           otpLoading(false);
  //           debugPrint('message code ${e.code}');
  //           if (e.code.toString() == 'invalid-phone-number') {
  //             appToastView(title: 'enter_valid_number'.tr);
  //           } else {
  //             appToastView(title: e.message.toString());
  //           }
  //           debugPrint("error :${e.message.toString()}");
  //         },
  //         codeAutoRetrievalTimeout: (verificationId) {
  //           otpLoading(false);
  //         },
  //         timeout: const Duration(seconds: 60));
  //   } catch (e) {
  //     otpLoading(false);
  //     debugPrint('otp exception ${e.toString()}');
  //   }
  // }

  /////////////

  // loginUser() async {
  //   if (passwordController.text.trim().isEmpty) {
  //     appToastView(title: 'pass_required'.tr);
  //   } else {
  //   //  Get.offAllNamed(Routes.dashBoard);
  //     try {
  //       isLoading(true);
  //       var fcmToken = await FirebaseMessaging.instance.getToken();
  //       var response =
  //           await ApiManager().requestAPi(ApiConstant.login_url, data: {
  //         'phone': userPhone.value,
  //         'password': passwordController.text,
  //         'device_token': fcmToken,
  //       });
  //       debugPrint('...........................${response.toString()}');
  //       if (response != null) {
  //         var data = loggedInUserResponseFromJson(response);
  //         var jsonData = jsonDecode(response.toString());
  //         if (jsonData['status'] == 200) {
  //           UserData.instance.userData = data.data;
  //           UserData.instance.baseUrl = data.baseUrl;
  //           debugPrint(
  //               'user data from singleton ${UserData.instance.userData!.driver.lastName.toString()}');
  //           storageBox.write(
  //               StorageConstants.loggedInData, jsonEncode(jsonData));
  //           debugPrint(
  //               'LOGIN successfully ${GetStorage().read(StorageConstants.loggedInData)}');
  //           Get.offAllNamed(Routes.dashBoard);
  //           appToastView(
  //               title: jsonData['message'].toString().capitalizeFirst!);
  //           isLoading(false);
  //         } else {
  //           appToastView(
  //               title: jsonData['message'].toString().capitalizeFirst!);
  //           isLoading(false);
  //         }
  //       } else {
  //         isLoading(false);
  //       }
  //       isLoading(false);
  //     } catch (e) {
  //       isLoading(false);
  //       debugPrint(e.toString());
  //     }
  //   }
  // }

  ////////////Forgot password///////////
  var checkOtp = 0.obs;

  // checkEmail() async {
  //   debugPrint('==========================Get email=========================');
  //   isLoading(true);
  //   var response = await ApiManager().requestAPi(ApiConstant.email_verification,
  //       data: {
  //         "email": emailController.text,
  //         "type": "user",
  //         "phone": userPhone.value
  //       });
  //   var jsonData = jsonDecode(response.toString());
  //   debugPrint('response from controller $response');
  //   if (response != null) {
  //     if (jsonData["status"] == 200) {
  //       checkOtp.value = jsonData["code"];
  //       startTimer();
  //       Get.to(EmailOtpView());
  //       isLoading(false);
  //       update();
  //     } else {
  //       appToastView(title: jsonData['message'].toString());
  //       isLoading(false);
  //     }
  //   } else {
  //     isLoading(false);
  //   }
  // }

  // resetPassword() async {
  //   debugPrint(
  //       '==========================Reset Password=========================');
  //   isLoading(true);
  //   var response =
  //       await ApiManager().requestAPi(ApiConstant.password_reset, data: {
  //     "email": emailController.text,
  //     "password": passwordController.text,
  //     "type": "user"
  //   });
  //   var jsonData = jsonDecode(response.toString());
  //   debugPrint('response from controller $response');
  //   if (response != null) {
  //     if (jsonData["status"] == 200) {
  //       passwordController.clear();
  //       emailController.clear();
  //       confirmPasswordController.clear();
  //       for (var i = 0; i < 3; i++) {
  //         Get.back();
  //       }
  //       isLoading(false);
  //       update();
  //     } else {
  //       appToastView(title: jsonData['message'].toString());
  //       isLoading(false);
  //     }
  //   } else {
  //     isLoading(false);
  //   }
  // }

  var emailOtp = ''.obs;

  updateEmailOtpCode(String code) {
    emailOtp.value = code;
    update();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /////////////
  ///Sign in Validation
  signInValidation() {
    if (emailController.text.isEmpty && passwordController.text.isEmpty) {
      customSnackBar(title: 'allFieldsAreRequired'.tr);
      return;
    } else if (loginEmailControler.text.isEmpty) {
      customSnackBar(title: 'Email is required'.tr);
      return;
    } else if (passwordController.text.isEmpty) {
      customSnackBar(title: 'passwordIsRequired'.tr);
      return;
    } else {
      if (passwordController.text.length < 8) {
        customSnackBar(title: 'passwordShouldBeMoreThan8Characters'.tr);
        return;
      } else {
        signInWithOtp();
        // sendOtpWithPhone(isSignIn: true);
      }
    }
  }

  checkLoginSignupStatus() async {
    AuthModel? auth = AuthService.instance.authModel;
    await Future.delayed(const Duration(milliseconds: 2000));
    if (auth == null) {
      //mainAuthScreen
      Get.offAllNamed(Routes.mainAuthScreen);
    } else {
      debugPrint("User exists::: ${auth.toJson()}");
      if (auth.data!.status == 200) {
        // Get.offAllNamed(Routes.dashBoard, arguments: {
        //   "index": 0,
        // });
      } else {
        if (auth.data!.firstName == null) {
          Get.offAllNamed(Routes.addAdditionalDetail);
        } else if (auth.data!.driver != null &&
            auth.data!.driver!.driverAdress == null) {
          Get.offAllNamed(Routes.driverAddressScreen);
        } else if (auth.data!.driver != null &&
            auth.data!.driver!.driverVehicle == null) {
          Get.offAllNamed(Routes.vehicleInformation);
        } else {
          checkDriverStatus();
          // authController.getDriverProfile();
          //  Get.offAllNamed(Routes.registerSuccess);
        }
      }
    }
  }

  checkDriverStatus() async {
    try {
      AuthModel? auth = AuthService.instance.authModel;
      debugPrint('......................${auth!.toJson()}');
      var response = await ApiManager()
          .requestAPI(ApiConstant.check_driver_profile, method: APIMethod.get);

      debugPrint('...............$response');
      var jsonData = jsonDecode(response.toString());
      if (jsonData['message'] == 'Driver not approved') {
        Get.offAllNamed(Routes.registerSuccess);
      } else {
        Get.offAllNamed(Routes.dashBoard, arguments: {
          "index": 0,
        });
      }
    } catch (e) {}
  }

  ///Sign in Driver
  signInDriver() async {
    debugPrint(
        '=========================Sign in Driver=========================');
    isLoading(true);
    try {
      var token = await FirebaseMessaging.instance.getToken();
      Map<String, String> data = {
        'phone': getNumber,
        'password': passwordController.text.trim(),
        'type': 'driver',
        'device_token': token.toString(),
      };
      dio.Response? response = await AuthRepository().loginRepo(data);

      if (response == null) {
        // customSnackBar(
        //     title: 'Network error or login failed. Please try again.');
        return;
      }

      var jsonData = jsonDecode(response.toString());

      final AuthModel authModel = AuthModel.fromJson(jsonData);
      AuthService.instance.clearAuth();
      AuthService.instance.setAuthModel(authModel);

      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        storageBox.write(StorageConstants.userToken, jsonData['data']['token']);
        debugPrint("Token:: ${storageBox.read(StorageConstants.userToken)}");

        checkLoginSignupStatus();
        setNumber = '';
        passwordController.text = '';
      } else {
        customSnackBar(title: jsonData['message'].toString());
      }
      isLoading(false);
    } catch (e) {
      debugPrint('Sign in Error: $e');
    } finally {
      isLoading(false);
    }
  }
 var userOtp=0.obs;
  sendOtpForget(String email) async {
    debugPrint(
        '=========================Send Otp to Driver=========================');
    isLoading(true);
    // try {
    Map<String, String> data = {
      'email': email,
      'type':'driver',
       'is_forget': 'true',
    };

    dio.Response? response = await AuthRepository().sendEmailOPT(data);

    if (response == null) {
      customSnackBar(title: 'Network error. Failed to send OTP.');
      return;
    }

    var jsonData = jsonDecode(response.toString());

    final AuthModel authModel = AuthModel.fromJson(jsonData);
    AuthService.instance.clearAuth();
    AuthService.instance.setAuthModel(authModel);

    debugPrint('response from controller $jsonData');

    if (jsonData['status_code'] == 200) {
      // storageBox.write(StorageConstants.userToken, jsonData['data']['token']);
      // debugPrint("Token:: ${storageBox.read(StorageConstants.userToken)}");
      debugPrint("Email:: $email");
      userOtp.value=jsonData['data']['otp_code'];
      debugPrint(
          "============> OTP FOR EMAIL:: ${jsonData['data']['otp_code']}");
      Get.toNamed(Routes.otpScreen, arguments: {
        'email': email,
        "route": OtpRoute.forgetPasswordEmail.name,
      });
      startTimer();
    } else {
      customSnackBar(title: jsonData['message'].toString());
    }
    isLoading(false);
    // } catch (e) {
    //   debugPrint('Sign up Error: $e');
    // } finally {
    //   isLoading(false);
    // }
  }
  sendOtp(String email) async {
    debugPrint(
        '=========================Send Otp to Driver=========================');
    isLoading(true);
    // try {
    Map<String, String> data = {
      'email': email,
    };

    dio.Response? response = await AuthRepository().sendEmailOPT(data);

    if (response == null) {
      customSnackBar(title: 'Network error. Failed to send OTP.');
      return;
    }

    var jsonData = jsonDecode(response.toString());

    final AuthModel authModel = AuthModel.fromJson(jsonData);
    AuthService.instance.clearAuth();
    AuthService.instance.setAuthModel(authModel);

    debugPrint('response from controller $jsonData');

    if (jsonData['status_code'] == 200) {
      // storageBox.write(StorageConstants.userToken, jsonData['data']['token']);
      // debugPrint("Token:: ${storageBox.read(StorageConstants.userToken)}");
      debugPrint("Email:: $email");
      debugPrint(
          "============> OTP FOR EMAIL:: ${jsonData['data']['otp_code']}");
      Get.toNamed(Routes.otpScreen, arguments: {
        'email': email,
        "route": OtpRoute.updateEmail.name,
      });
      startTimer();
    } else {
      customSnackBar(title: jsonData['message'].toString());
    }
    isLoading(false);
    // } catch (e) {
    //   debugPrint('Sign up Error: $e');
    // } finally {
    //   isLoading(false);
    // }
  }

  /// Update Email
  Future<void> updateEmail() async {
    debugPrint(
        '=========================Update Email=========================');
    isLoading(true);

    try {
      // Prepare data for the API call
      final data = {'email': emailController.text.trim()};

      // Make API call to update email
      final response = await AuthRepository().updateEmailRepo(data);

      // Handle null response
      if (response == null) {
        customSnackBar(title: 'Network error. Failed to update email.');
        return;
      }

      // Parse JSON response
      final jsonData = jsonDecode(response.toString()) as Map<String, dynamic>;
      final authModel = AuthModel.fromJson(jsonData);
      // // Update AuthService with new model
      AuthService.instance
        ..clearAuth()
        ..setAuthModel(authModel);
      // Check API response status
      if (jsonData['status_code'] == 200) {
        // Create new AuthModel from response

        debugPrint('Response: $jsonData');

        // Navigate to PersonalInfo screen
        Get.offAll(() => PersonalInfo());
      } else {
        customSnackBar(
            title:
                jsonData['message']?.toString() ?? 'Failed to update email.');
      }
    } catch (e, stackTrace) {
      debugPrint('Update email error: $e\n$stackTrace');
      customSnackBar(title: 'An error occurred while updating email.');
    } finally {
      isLoading(false);
    }
  }

// forget Password
  forgetPasswordWithPhone() async {
    debugPrint(
        '=========================Forget Password with phone number=========================');
    isLoading(true);
    try {
      Map<String, String> data = {
        'phone': getNumber,
        'password': passwordController.text.trim(),
      };
      dio.Response? response = await AuthRepository().forgetPasswordRepo(data);

      if (response == null) {
        customSnackBar(title: 'Network error. Failed to reset password.');
        return;
      }

      var jsonData = jsonDecode(response.toString());

      // final AuthModel authModel = AuthModel.fromJson(jsonData);
      // AuthService.instance.clearAuth();
      // AuthService.instance.setAuthModel(authModel);

      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        // storageBox.write(StorageConstants.userToken, jsonData['data']['token']);
        // debugPrint("Token:: ${storageBox.read(StorageConstants.userToken)}");
        // await FirebaseAuth.instance.currentUser?.updatePhoneNumber(getNumber);
        customSnackBar(
          title: jsonData['message'].toString(),
        );
        Get.offAndToNamed(Routes.loginScreen);
        // Get.toEnd(() => PersonalInfo());
      } else {
        // Show the backend error message
        String errorMsg = jsonData['message'] ??
            'Failed to Forget password, using phone number';
        if (jsonData['errors'] != null && jsonData['errors']['phone'] != null) {
          errorMsg = jsonData['errors']['phone'][0];
        }
        customSnackBar(title: errorMsg);
      }
    } catch (e) {
      customSnackBar(title: 'An error occurred while updating phone number');
      debugPrint('Sign up Error: $e');
    } finally {
      isLoading(false);
    }
  }

  /// Update Phone
  updatePhoneNumber() async {
    debugPrint(
        '=========================Update Phone Number=========================');
    isLoading(true);
    try {
      Map<String, String> data = {
        'phone': getNumber,
      };

      dio.Response? response = await AuthRepository().updatePhoneRepo(data);

      if (response == null) {
        customSnackBar(title: 'Network error. Failed to update phone number.');
        return;
      }

      var jsonData = jsonDecode(response.toString());

      final authModel = AuthModel.fromJson(jsonData);

      // Update AuthService with new model
      AuthService.instance.clearAuth();
      AuthService.instance.setAuthModel(authModel);
      // // 1. Save the current token before doing anything
      // final currentToken = storageBox.read(StorageConstants.userToken);
      // debugPrint('Current token before update: $currentToken');

      // // 2. Create the new auth model from the response
      // final AuthModel authModel =
      //
      // .fromJson(jsonData);

      // // 3. Since the phone update API doesn't return a token, manually set it
      // if (currentToken != null && authModel.data != null) {
      //   authModel.data!.token = currentToken;
      //   debugPrint('Manually set token in new AuthModel: $currentToken');
      // }

      // // 4. Update AuthService with the new model (that now has the token)
      // AuthService.instance.clearAuth();
      // AuthService.instance.setAuthModel(authModel);

      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        // 5. Double-check the token is still in storage
        // if (currentToken != null) {
        //   storageBox.write(StorageConstants.userToken, currentToken);
        //   debugPrint('Re-saved token to storage: $currentToken');
        // }

        // debugPrint("Token:: ${AuthService.instance.userToken}");
        await FirebaseAuth.instance.currentUser?.unlink('phone');

        /// ✅ Update Firebase phone number if verified credential exists
        if (storedCredential != null) {
          try {
            debugPrint('Updating Firebase phone number with stored credential');
            debugPrint('Stored credential: $storedCredential');
            await FirebaseAuth.instance.currentUser
                ?.updatePhoneNumber(storedCredential!);
            debugPrint('Firebase phone number updated successfully');
            Get.offAll(() => PersonalInfo());
          } catch (firebaseError) {
            debugPrint('Firebase update failed: $firebaseError');

            customSnackBar(title: 'Firebase update failed. Try again.');
          } finally {
            storedCredential = null; // Clear it after use
          }
        } else {
          debugPrint('No stored credential available for Firebase update');
        }
      } else {
        String errorMsg =
            jsonData['message'] ?? 'Failed to update phone number';
        if (jsonData['errors'] != null && jsonData['errors']['phone'] != null) {
          errorMsg = jsonData['errors']['phone'][0];
        }
        customSnackBar(title: errorMsg);
      }
    } catch (e) {
      customSnackBar(title: 'An error occurred while updating phone number');
      debugPrint('Sign up Error: $e');
    } finally {
      isLoading(false);
    }
  }

  var controoller = Get.find<BankController>();

  createCustomerApiRequest(String name, String email) async {
    var customer = await controoller.createCustomerOnStripe(
      name: name.trim(),
      email: email.trim(),
    );
    var customerId = customer['id'];
    debugPrint('createCustomerApiRequest ---> $customerId');
    isLoading(true);
    return customerId;
  }

  /// Sign Up driver
  sigUpDriver() async {
    debugPrint(
        '=========================Sign Up Driver=========================');
    isLoading(true);
    try {
      var token = await FirebaseMessaging.instance.getToken();
      var stripeId = await createCustomerApiRequest(
          '',
          // '${firstNameController.text} ${lastNameController.text}',
          emailController.text);

      if (stripeId == null) {
        return customSnackBar(
            title: 'Failed to create Stripe customer. Please try again.');
      }
      Map<String, String> data = {
        'email': emailController.text.trim(),
        'password': passwordController.text.trim(),
        'device_token': token.toString(),
        'stripe_customer_id': stripeId.toString(),
      };
      dio.Response? response = await AuthRepository().registerRepo(data);

      if (response == null) {
        //  customSnackBar(title: 'Network error. Failed to register.');
        return;
      }

      var jsonData = jsonDecode(response.toString());

      final AuthModel authModel = AuthModel.fromJson(jsonData);
      AuthService.instance.clearAuth();
      AuthService.instance.setAuthModel(authModel);

      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        storageBox.write(StorageConstants.userToken, jsonData['data']['token']);
        debugPrint("Token:: ${storageBox.read(StorageConstants.userToken)}");
        Get.toNamed(Routes.otpScreen, arguments: {
          'email': emailController.text.toString(),
          "route": OtpRoute.signupEmail.name
        });
        startTimer();
      } else {
        customSnackBar(title: jsonData['message'].toString());
      }
      isLoading(false);
    } catch (e) {
      debugPrint('Sign up Error: $e');
    } finally {
      isLoading(false);
    }
  }

  bool isValidEmail(String email) {
    // Trim whitespace first
    email = email.trim();

    // More lenient but still valid email regex
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      caseSensitive: false,
    );

    return emailRegex.hasMatch(email);
  }

  /// Sign up Validator
  signUpValidation() {
    if (emailController.text.isEmpty &&
        passwordController.text.isEmpty &&
        confirmPassController.text.isEmpty) {
      customSnackBar(title: 'allFieldsAreRequired'.tr);
      return;
    } else if (emailController.text.isEmpty) {
      customSnackBar(title: 'emailIsRequired'.tr);
      return;
    } else if (passwordController.text.isEmpty) {
      customSnackBar(title: 'passwordIsRequired'.tr);
      return;
    } else if (confirmPassController.text.isEmpty) {
      customSnackBar(title: 'confirmPasswordIsRequired'.tr);
      return;
    } else {
      if (isValidEmail(emailController.text) == false) {
        debugPrint('Invalid email format: ${emailController.text}');
        customSnackBar(title: 'enterAValidEmail'.tr);
        return;
      } else if (passwordController.text.length < 8) {
        customSnackBar(title: 'passwordShouldBeMoreThan8Characters'.tr);
        return;
      } else if (confirmPassController.text.length < 8) {
        customSnackBar(title: 'passwordShouldBeMoreThan8Characters'.tr);
        return;
      } else if (passwordController.text != confirmPassController.text) {
        customSnackBar(title: '"passwordConfirmPasswordShouldBeSame"'.tr);
        return;
      } else {
        sigUpDriver();
      }
    }
  }

  ///verify Otp from Email
  verifyEmailOtp() async {
    debugPrint(
        '=========================Verify Email Otp=========================');
    isLoading(true);
    try {
      // Debug the email being used
      debugPrint('Email being verified: ${emailController.text.trim()}');
      debugPrint('OTP code entered: ${pinController.text.trim()}');

      if (emailController.text.trim().isEmpty) {
        customSnackBar(title: 'Email is required for verification');
        isLoading(false);
        return;
      }

      if (pinController.text.trim().isEmpty) {
        customSnackBar(title: 'OTP code is required');
        isLoading(false);
        return;
      }

      Map<String, String> data = {
        'email': emailController.text.trim(),
        'otp_code': pinController.text.trim(),
      };

      debugPrint('Sending verification data: $data');

      var response = await AuthRepository().verifyOtpRepo(data);
      if (response == null) {
        customSnackBar(title: 'Network error. Please try again.');
        isLoading(false);
        return;
      }

      var jsonData = jsonDecode(response.toString());
      debugPrint('Verification response: $jsonData');

      if (jsonData['status_code'] == 200) {
        pinController.text = "";
        Get.toNamed(Routes.addAdditionalDetail);
        // Get.toNamed(Routes.phoneNumberScreen);
      } else {
        String errorMsg = jsonData['message'] ?? 'Verification failed';
        if (jsonData['errors'] != null && jsonData['errors']['email'] != null) {
          errorMsg = jsonData['errors']['email'][0];
        } else if (jsonData['errors'] != null &&
            jsonData['errors']['otp_code'] != null) {
          errorMsg = jsonData['errors']['otp_code'][0];
        }
        customSnackBar(title: errorMsg);
      }
    } catch (e) {
      debugPrint('Verify Email Otp Error: $e');
      customSnackBar(title: 'An error occurred during verification');
    } finally {
      isLoading(false);
    }
  }

  updateVerifyEmailOtp() async {
    debugPrint(
        '=========================Update Verify Email Otp=========================');
    isLoading(true);
    try {
      // Debug the email being used
      debugPrint('Email being verified: ${emailController.text.trim()}');
      debugPrint('OTP code entered: ${pinController.text.trim()}');

      if (emailController.text.trim().isEmpty) {
        customSnackBar(title: 'Email is required for verification');
        isLoading(false);
        return;
      }

      if (pinController.text.trim().isEmpty) {
        customSnackBar(title: 'OTP code is required');
        isLoading(false);
        return;
      }

      Map<String, String> data = {
        'email': emailController.text.trim(),
        'otp_code': pinController.text.trim(),
      };

      debugPrint('Sending verification data: $data');

      var response = await AuthRepository().verifyOtpRepo(data);
      if (response == null) {
        customSnackBar(title: 'Network error. Please try again.');
        isLoading(false);
        return;
      }

      var jsonData = jsonDecode(response.toString());
      // final currentToken = storageBox.read(StorageConstants.userToken);
      // debugPrint('Current token before update: $currentToken');

      // // 2. Create the new auth model from the response
      // final AuthModel authModel = AuthModel.fromJson(jsonData);

      // // 3. Since the phone update API doesn't return a token, manually set it
      // if (currentToken != null && authModel.data != null) {
      //   authModel.data!.token = currentToken;
      //   debugPrint('Manually set token in new AuthModel: $currentToken');
      // }

      // // 4. Update AuthService with the new model (that now has the token)
      // AuthService.instance.clearAuth();
      // AuthService.instance.setAuthModel(authModel);
      debugPrint('Verification response: $jsonData');

      if (jsonData['status_code'] == 200) {
        pinController.text = "";
        // Get.snackbar(
        //   'Success',
        //   'Email verified successfully!',
        //   snackPosition: SnackPosition.TOP,
        //   backgroundColor: Colors.green,
        //   colorText: Colors.white,
        // );
        Get.to(() => UpdateEmailScreen());
      } else {
        String errorMsg = jsonData['message'] ?? 'Verification failed';
        if (jsonData['errors'] != null && jsonData['errors']['email'] != null) {
          errorMsg = jsonData['errors']['email'][0];
        } else if (jsonData['errors'] != null &&
            jsonData['errors']['otp_code'] != null) {
          errorMsg = jsonData['errors']['otp_code'][0];
        }
        customSnackBar(title: errorMsg);
      }
    } catch (e) {
      debugPrint('Update Verify Email Otp Error: $e');
      customSnackBar(title: 'An error occurred during verification');
    } finally {
      isLoading(false);
    }
  }

  /// Send Otp From Number
  // sendOtpWithPhone({bool resend = false, dynamic isSignIn = false}) async {
  //   try {
  //     otpLoading(true);
  //     debugPrint('sending to$getNumber');
  //     await FirebaseAuth.instance.verifyPhoneNumber(
  //         phoneNumber: getNumber,
  //         codeSent: (verificationId, resendToken) {
  //           otpLoading(false);
  //           appToastView(title: 'code_sent'.tr);
  //           code.value = verificationId;
  //           startTimer();
  //           if (resend) {
  //           } else {
  //             // Handle different cases based on isSignIn value type
  //             if (isSignIn is bool && isSignIn == true) {
  //               print('Sign in with phone number: $getNumber');
  //               Get.toNamed(Routes.otpScreen, arguments: {
  //                 'email': getNumber.toString(),
  //                 "route": OtpRoute.loginWithPhone.name
  //               });
  //             } else if (isSignIn is bool && isSignIn == false) {
  //               print('Sign up with phone number: $getNumber');
  //               passwordController.clear();
  //               Get.toNamed(Routes.otpScreen, arguments: {
  //                 'email': getNumber.toString(),
  //                 "route": OtpRoute.signupPhone.name
  //               });
  //             } else if (isSignIn is String && isSignIn == 'update') {
  //               // When isSignIn is a string or any other type (update flow)
  //               print('Update phone number: $getNumber');
  //               Get.toNamed(Routes.otpScreen, arguments: {
  //                 'email': getNumber.toString(),
  //                 "route": OtpRoute.updatePhone.name
  //               });
  //             } else {
  //               print('Update phone number: $getNumber');
  //               Get.toNamed(Routes.otpScreen, arguments: {
  //                 'email': getNumber.toString(),
  //                 "route": OtpRoute.forgetPasswordEmail.name,
  //               });
  //             }
  //           }
  //           update();
  //           debugPrint('code send');
  //           debugPrint(code.value);
  //         },
  //         verificationCompleted: (credential) {
  //           otpLoading(false);
  //           debugPrint('User verified');
  //         },
  //         verificationFailed: (e) {
  //           otpLoading(false);
  //           debugPrint('message code ${e.code}');
  //           if (e.code.toString() == 'invalid-phone-number') {
  //             appToastView(title: 'enter_valid_number'.tr);
  //           } else {
  //             appToastView(title: e.message.toString());
  //           }
  //           debugPrint("error :${e.message.toString()}");
  //         },
  //         codeAutoRetrievalTimeout: (verificationId) {
  //           otpLoading(false);
  //         },
  //         timeout: const Duration(seconds: 60));
  //   } catch (e) {
  //     otpLoading(false);
  //     debugPrint('otp exception ${e.toString()}');
  //   } finally {
  //     otpLoading(false);
  //   }
  // }
  sendOtpWithPhone({
    bool resend = false,
    dynamic isSignIn = false,
    bool isForgetPassword = false,
  }) async {
    try {
      otpLoading(true);
      debugPrint('Sending OTP to: $getNumber');

      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: getNumber,
        codeSent: (verificationId, resendToken) {
          otpLoading(false);
          isLoading(false); // Stop the loading from checkUserExist
          appToastView(title: 'code_sent'.tr);
          code.value = verificationId;
          startTimer();

          if (!resend) {
            // Route based on the flow type
            if (isForgetPassword) {
              debugPrint('Forgot password flow: $getNumber');
              Get.toNamed(Routes.otpScreen, arguments: {
                'email': getNumber.toString(),
                'route': OtpRoute.forgetPasswordPhone.name,
              });
            } else if (isSignIn is bool && isSignIn == true) {
              debugPrint('Sign in with phone number: $getNumber');
              Get.toNamed(Routes.otpScreen, arguments: {
                'email': getNumber.toString(),
                'route': OtpRoute.loginWithPhone.name,
              });
            } else if (isSignIn is bool && isSignIn == false) {
              debugPrint('Sign up with phone number: $getNumber');
              passwordController.clear();
              Get.toNamed(Routes.otpScreen, arguments: {
                'email': getNumber.toString(),
                'route': OtpRoute.signupPhone.name,
              });
            } else if (isSignIn is String && isSignIn == 'update') {
              debugPrint('Update phone number: $getNumber');
              Get.toNamed(Routes.otpScreen, arguments: {
                'email': getNumber.toString(),
                'route': OtpRoute.updatePhone.name,
              });
            }
          }
          update();
        },
        verificationCompleted: (credential) {
          otpLoading(false);
          isLoading(false);
          debugPrint('User verified automatically');
        },
        verificationFailed: (e) {
          otpLoading(false);
          isLoading(false);
          debugPrint('Verification failed: ${e.code}');

          if (e.code == 'invalid-phone-number') {
            appToastView(title: 'enter_valid_number'.tr);
          } else {
            appToastView(title: e.message ?? 'Verification failed');
          }
        },
        codeAutoRetrievalTimeout: (verificationId) {
          otpLoading(false);
        },
        timeout: const Duration(seconds: 60),
      );
    } catch (e) {
      otpLoading(false);
      isLoading(false);
      debugPrint('OTP exception: ${e.toString()}');
      appToastView(title: 'Failed to send OTP');
    }
  }

  /// verify Number otp
  // verifyNumberOtp(dynamic isRegisterOtp) async {
  //   isLoading(true);
  //   debugPrint('======================= verifyOtp ==========================');
  //   PhoneAuthCredential credential = PhoneAuthProvider.credential(
  //       verificationId: code.value, smsCode: pinController.text);

  //   // Store the credential for later use in updatePhoneNumber
  //   storedCredential = credential;
  //   debugPrint('Stored PhoneAuthCredential for future use');

  //   try {
  //     UserCredential userCredential =
  //         await FirebaseAuth.instance.signInWithCredential(credential);
  //     if (userCredential.user != null) {
  //       // Handle different cases based on isRegisterOtp value type
  //       if (isRegisterOtp is bool && isRegisterOtp == true) {
  //         debugPrint('Registration flow - navigating to additional details');
  //         // Update Firebase phone number for new registration
  //         //await updateFirebasePhoneNumber(credential);
  //         Get.toNamed(Routes.addAdditionalDetail);
  //       } else if (isRegisterOtp is bool && isRegisterOtp == false) {
  //         debugPrint('Sign in flow - verifying OTP with backend');

  //         // Update Firebase phone number if needed (for sign-in)
  //         // await updateFirebasePhoneNumber(credential);

  //         // Use OTP-based authentication instead of password-based
  //         await signInWithOtp();
  //         // Clear controllers after successful authentication
  //         pinController.text = '';
  //         pinPutController.clear();
  //         start.value = 0;
  //       } else if (isRegisterOtp is String && isRegisterOtp == 'update') {
  //         debugPrint('Update flow - isRegisterOtp: $isRegisterOtp');
  //         // Update Firebase phone number with proper credential
  //         //await updateFirebasePhoneNumber(credential);
  //         storedCredential = PhoneAuthProvider.credential(
  //           verificationId: code.value,
  //           smsCode: pinController.text,
  //         );
  //         // For updating phone number (when isRegisterOtp is a string or other non-boolean)
  //         Get.to(() => UpdatePhoneNumberScreen(
  //               phoneNumber: getNumber.toString(),
  //             ));
  //         Get.snackbar(
  //           'Success',
  //           'Phone number verified successfully!',
  //           snackPosition: SnackPosition.TOP,
  //           backgroundColor: Colors.green,
  //           colorText: Colors.white,
  //         );
  //         // Get.back(); // Return to previous screen
  //       } else {
  //         // Handle unknown flow
  //         debugPrint('Unknown flow - isRegisterOtp: $isRegisterOtp');
  //         customSnackBar(
  //             title: 'Forget password flow - isRegisterOtp: $isRegisterOtp');
  //         Get.to(() => ForgetPasswordScreen());
  //       }
  //     }
  //   } on FirebaseAuthException catch (ex) {
  //     isLoading(false);
  //     debugPrint('${ex.code} code');
  //     if (ex.code.toString() == 'invalid-verification-code') {
  //       appToastView(title: 'invalid_code'.tr);
  //     } else {
  //       appToastView(title: ex.message.toString());
  //       debugPrint("Firebase Otp Verify:: ${ex.message}");
  //     }
  //   }
  // }

  verifyNumberOtp(dynamic isRegisterOtp) async {
    try {
      isLoading(true);
      debugPrint('Verifying OTP...');

      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: code.value,
        smsCode: pinController.text,
      );

      storedCredential = credential;

      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      if (userCredential.user != null) {
        isLoading(false);

        // Handle different flow types
        if (isRegisterOtp is bool && isRegisterOtp == true) {
          debugPrint('Registration flow - navigating to additional details');
          Get.toNamed(Routes.addAdditionalDetail);
        } else if (isRegisterOtp is bool && isRegisterOtp == false) {
          debugPrint('Sign in flow - verifying OTP with backend');
          await signInWithOtp();
          // _clearOtpFields();
        } else if (isRegisterOtp is String && isRegisterOtp == 'update') {
          debugPrint('Update phone flow');
          Get.to(() => UpdatePhoneNumberScreen(
                phoneNumber: getNumber.toString(),
              ));
          // Get.snackbar(
          //   'Success',
          //   'Phone number verified successfully!',
          //   snackPosition: SnackPosition.TOP,
          //   backgroundColor: Colors.green,
          //   colorText: Colors.white,
          // );
        } else if (isRegisterOtp is String &&
            isRegisterOtp == 'forgetPasswordPhone') {
          debugPrint(
              'Forgot password flow - navigating to new password screen');
          //   _clearOtpFields();
          Get.off(() => NewPasswordView()); // Use Get.off to prevent going back
        } else {
          debugPrint('Unknown flow type: $isRegisterOtp');
          customSnackBar(title: 'Unknown flow type');
        }
      }
    } on FirebaseAuthException catch (ex) {
      isLoading(false);
      debugPrint('Firebase error: ${ex.code}');

      if (ex.code == 'invalid-verification-code') {
        appToastView(title: 'invalid_code'.tr);
      } else {
        appToastView(title: ex.message ?? 'Verification failed');
      }
    } catch (e) {
      isLoading(false);
      debugPrint('Verification exception: ${e.toString()}');
      appToastView(title: 'Failed to verify OTP');
    }
  }

  /// Additional  info validation
  additionalInfoValidation() {
    if (firstNameController.text.isEmpty &&
        lastNameController.text.isEmpty &&
        // getNumber == '' &&
        getImagePath == "" &&
        selectedDate == null) {
      customSnackBar(title: 'allFieldsAreRequired'.tr);
      return;
    } else if (firstNameController.text.isEmpty) {
      customSnackBar(title: 'firstNameIsRequired'.tr);
      return;
    } else if (lastNameController.text.isEmpty) {
      customSnackBar(title: 'lastNameIsRequired'.tr);
      return;
    } else if (getImagePath == "") {
      customSnackBar(title: 'image_is_required'.tr);
      return;
    } else if (selectedDate == null) {
      customSnackBar(title: 'dob_required'.tr);
      return;
    } else {
      addAdditionalInfo();
    }
  }

  DateTime? selectedDate;
  var isAdditionalLoading = false.obs;

  /// Add additional Information
  addAdditionalInfo() async {
    debugPrint(
        '=========================Add Additional Info Driver=========================');
    isAdditionalLoading(true);

    try {
      // Validate required fields before making API call
      if (firstNameController.text.trim().isEmpty) {
        customSnackBar(title: 'First name is required');
        return;
      }

      if (lastNameController.text.trim().isEmpty) {
        customSnackBar(title: 'Last name is required');
        return;
      }

      if (selectedDate == null) {
        customSnackBar(title: 'Date of birth is required');
        return;
      }

      // if (getNumber == null || getNumber!.isEmpty) {
      //   customSnackBar(title: 'Phone number is required');
      //   return;
      // }

      // Validate image path
      if (getImagePath == null || getImagePath!.isEmpty) {
        customSnackBar(title: 'Profile image is required');
        return;
      }

      // Check if image file exists
      File imageFile = File(getImagePath!);
      if (!await imageFile.exists()) {
        customSnackBar(title: 'Selected image file does not exist');
        return;
      }

      debugPrint('Image path: $getImagePath');
      debugPrint('Image file exists: ${await imageFile.exists()}');
      debugPrint('Image file size: ${await imageFile.length()} bytes');

      // Create FormData with proper image handling
      dio.FormData data = dio.FormData.fromMap({
        'first_name': firstNameController.text.trim(),
        'middle_name': middleNameController.text.trim(),
        'last_name': lastNameController.text.trim(),
        'date_of_birth': selectedDate!
            .toIso8601String()
            .split('T')[0], // Format as YYYY-MM-DD
        //  'phone': getNumber!,
      });

      // Add image file with proper field name and filename
      data.files.add(MapEntry(
        'image', // Changed from 'profile_image' to 'image' based on API error
        await dio.MultipartFile.fromFile(
          getImagePath!,
          //   filename: 'profile_image.jpg',
          //   contentType: MediaType('image', 'jpeg'),
        ),
      ));

      debugPrint('📦 FormData fields: ${data.fields}');
      debugPrint('📦 FormData files: ${data.files.length} file(s)');

      // Make API call with proper error handling
      dio.Response? response =
          await AuthRepository().addAdditionalInfoRepo(data);

      // Check if response is null
      if (response == null) {
        customSnackBar(title: 'No response received from server');
        return;
      }

      debugPrint('✅ Response status: ${response.statusCode}');
      debugPrint('✅ Response data: ${response.data}');

      // Handle response based on type
      Map<String, dynamic> jsonData;
      if (response.data is String) {
        jsonData = jsonDecode(response.data);
      } else if (response.data is Map<String, dynamic>) {
        jsonData = response.data;
      } else {
        debugPrint('Unexpected response type: ${response.data.runtimeType}');
        customSnackBar(title: 'Unexpected response format');
        return;
      }

      debugPrint('📋 Parsed JSON: $jsonData');

      // Check response status
      if (jsonData.containsKey('status_code')) {
        int statusCode = jsonData['status_code'] ?? 0;

        if (statusCode == 200) {
          // Success - update auth model
          try {
            final AuthModel authModel = AuthModel.fromJson(jsonData);
            AuthService.instance.clearAuth();
            AuthService.instance.setAuthModel(authModel);

            debugPrint('✅ Auth model updated successfully');
            debugPrint('🔐 New token: ${AuthService.instance.userToken}');

            Get.toNamed(Routes.driverAddressScreen);
          } catch (e) {
            debugPrint('Error updating auth model: $e');
            customSnackBar(title: 'Profile updated but failed to save locally');
          }
        } else {
          // API error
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
          // Validation error
          var errorData = dioError.response!.data;
          if (errorData is Map && errorData.containsKey('message')) {
            customSnackBar(title: errorData['message'].toString());
          } else {
            customSnackBar(
                title: 'Validation failed. Please check your inputs.');
          }
        } else if (statusCode >= 500) {
          //   customSnackBar(title: 'Server error. Please try again later.');
        } else {
          customSnackBar(title: 'Request failed. Please try again.');
        }
      } else {
        //  customSnackBar(title: 'Network error. Please check your connection.');
      }
    } catch (e) {
      debugPrint('🚨 Unexpected Error: $e');
      debugPrint('🚨 Error Type: ${e.runtimeType}');
      //customSnackBar(title: 'An unexpected error occurred');
    } finally {
      isAdditionalLoading(false);
    }
  }

  addressValidation() {
    if (addressController.text.isEmpty &&
        cityController.text.isEmpty &&
        countryController.text.isEmpty &&
        zipCodeController.text.isEmpty) {
      customSnackBar(title: 'allFieldsAreRequired'.tr);
      return;
    } else if (addressController.text.isEmpty) {
      customSnackBar(title: "address_is_required".tr);
      return;
    } else if (cityController.text.isEmpty) {
      customSnackBar(title: "city_is_required".tr);
      return;
    } else if (countryController.text.isEmpty) {
      customSnackBar(title: "country_is_required".tr);
      return;
    } else if (zipCodeController.text.isEmpty) {
      customSnackBar(title: "zipcode_is_required".tr);
      return;
    } else {
      addDriverAddress();
    }
  }

  var addAddressLoading = false.obs;

  /// Add address Information
  addDriverAddress() async {
    debugPrint(
        '=========================Add Driver Address=========================');
    addAddressLoading(true);
    try {
      Map<String, String> data = {
        'address': addressController.text.trim(),
        'apartment': aptPoBoxController.text.trim(),
        'city': cityController.text.trim(),
        'country': countryController.text.trim(),
        'state': stateController.text.trim(),
        'zip_code': zipCodeController.text.trim(),
        'lat': driverLat.value.toString(),
        'lng': driverLong.value.toString(),
      };
      var response = await AuthRepository().addDriverAddress(data);
      if (response == null) {
        isLoading(false);
        return;
      }

      var jsonData = jsonDecode(response.toString());
      debugPrint('response from controller $jsonData');
      final AuthModel authModel = AuthModel.fromJson(jsonData);
      AuthService.instance.clearAuth();
      AuthService.instance.setAuthModel(authModel);
      if (jsonData['status_code'] == 200) {
        Get.toNamed(Routes.vehicleInformation);
      } else {
        customSnackBar(title: jsonData['message'].toString());
      }
    } catch (e) {
      debugPrint('Verify Email Otp Error: $e');
    } finally {
      addAddressLoading(false);
    }
  }

  final dr = Rxn<DriverProfile>();

  /// Get Driver Profile
  Future<void> getDriverProfile() async {
    debugPrint('========== Get Driver Profile ==========');

    try {
      isLoading(true);

      dio.Response response = await AuthRepository().driverProfileRepo();

      debugPrint('Raw Response: ${response.toString()}');

      // ✅ Parse response properly
      final jsonResponse = jsonDecode(response.toString());
      DriverProfileResponse profileResponse =
          DriverProfileResponse.fromJson(jsonResponse);

      debugPrint('Parsed Response: ${profileResponse.statusCode}');

      if (profileResponse.statusCode == 200) {
        // ✅ Set the driver profile data
        dr.value = profileResponse.data;

        debugPrint(
            '✅ Profile loaded: ${dr.value?.firstName} ${dr.value?.lastName}');

        // ✅ Success message
        // Get.snackbar(
        //   'Success',
        //   'Profile loaded successfully',
        //   snackPosition: SnackPosition.TOP,
        //   backgroundColor: Colors.green,
        //   colorText: Colors.white,
        //   duration: Duration(seconds: 2),
        // );
      } else {
        // ❌ Handle API error
        debugPrint('❌ API Error: ${profileResponse.message}');

        // customSnackBar(
        //   title: 'Error',
        //   message: profileResponse.message ?? 'Failed to load profile',
        // );
      }
    } on dio.DioException catch (e) {
      // ❌ Handle Dio errors (network, timeout, etc.)
      debugPrint('❌ Dio Error: ${e.message}');

      String errorMessage = 'Network error';
      if (e.type == dio.DioExceptionType.connectionTimeout) {
        errorMessage = 'Connection timeout';
      } else if (e.type == dio.DioExceptionType.receiveTimeout) {
        errorMessage = 'Server not responding';
      } else if (e.response != null) {
        errorMessage = 'Server error: ${e.response?.statusCode}';
      }

      // customSnackBar(
      //   title: 'Error',
      //   message: errorMessage,
      // );
    } catch (e, stackTrace) {
      // ❌ Handle any other errors
      debugPrint('❌ Unexpected Error: $e');
      debugPrint('❌ Unexpected Error: $stackTrace');

      //   customSnackBar(
      //     title: 'Error',
      //  /   message: 'Something went wrong: $e',
      //   );
    } finally {
      isLoading(false);
    }
  }

  var vehicleList = <VehiclesData>[].obs;

  var selectedVehicleId = 0.obs;

  var selectedCategoryId = 0.obs;
 
 var vehicleCategoryList = <VehicleCategory>[].obs;

  /// Get Vehicle
  getVehicle() async {
    debugPrint(
        '========================= Get Vehicle =========================');
    isLoading(true);
    try {
      dio.Response response = await AuthRepository().vehicleRepo();

      var jsonData = jsonDecode(response.toString());
      final VehiclesResponse vehicle = VehiclesResponse.fromJson(jsonData);
      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        vehicleList.value = vehicle!.data!.vehicles??[];
         vehicleCategoryList.value = vehicle.data?.vehicleCategory ?? [];
      } else {
        customSnackBar(title: jsonData['message'].toString());
      }
    } catch (e) {
      debugPrint('Get vehicle Error: $e');
      isLoading(true);
    } finally {
      isLoading(false);
    }
  }

  // void vehicleValidation(int index) {
  //   if (selectedVehicleId.value == 0) {
  //     customSnackBar(title: "select_vehicle_first".tr);
  //     return;
  //   }
  //
  //   if (vehicleImages.isEmpty) {
  //     customSnackBar(title: "add_vehicle_images".tr);
  //     return;
  //   }
  //
  //   if (index == 0) {
  //     addDriverVehicle();
  //     return;
  //   }
  //
  //   // Additional checks for index != 0
  //   if (vehicleNumberController.text.isEmpty) {
  //     customSnackBar(title: "add_vehicle_number".tr);
  //     return;
  //   }
  //
  //   if (getFontLicensePath.isEmpty) {
  //     customSnackBar(title: "pleaseAddFrontSideOfYourLicense".tr);
  //     return;
  //   }
  //
  //   if (getBackLicensePath.isEmpty) {
  //     customSnackBar(title: "pleaseAddBackSideOfYourLicense".tr);
  //     return;
  //   }
  //
  //   // All validations passed
  //   addDriverVehicle();
  // }

  ///Add vehicle
  var isLoadingAdding = false.obs;

  // addDriverVehicle() async {
  //   debugPrint(
  //       '=========================Add Vehicle Dettail =========================');
  //   isLoadingAdding(true);
  //
  //   List<dio.MultipartFile> vehicleImagesList = [];
  //   for (int i = 0; i < vehicleImages.length; i++) {
  //     vehicleImagesList
  //         .add(await dio.MultipartFile.fromFile(vehicleImages[i].path));
  //   }
  //
  //   try {
  //     dio.FormData data = dio.FormData.fromMap({
  //       'vehicle_id': selectedVehicleId,
  //       'vehicle_number': vehicleNumberController.text.trim(),
  //       "vehicle_images[]": vehicleImagesList,
  //       "front_licence_image": getFontLicensePath == ''
  //           ? null
  //           : dio.MultipartFile.fromFile(getFontLicensePath),
  //       "back_licence_image": getBackLicensePath == ''
  //           ? null
  //           : dio.MultipartFile.fromFile(getBackLicensePath),
  //     });
  //     var response = await AuthRepository().addVehicleRepo(data);
  //     if (response == null) {
  //       isLoadingAdding(false);
  //       return;
  //     }
  //
  //     var jsonData = jsonDecode(response.toString());
  //     debugPrint('response from controller $jsonData');
  //     final AuthModel authModel = AuthModel.fromJson(jsonData);
  //     AuthService.instance.clearAuth();
  //     AuthService.instance.setAuthModel(authModel);
  //     if (jsonData['status_code'] == 200) {
  //       Get.toNamed(Routes.registerSuccess);
  //     } else {
  //       customSnackBar(title: jsonData['message'].toString());
  //     }
  //   } catch (e) {
  //     debugPrint('Add Vehicle Error: $e');
  //     isLoadingAdding(false);
  //   } finally {
  //     isLoadingAdding(false);
  //   }
  // }
  // void vehicleValidation(int index) {
  //   if (selectedVehicleId.value == 0) {
  //     customSnackBar(title: "select_vehicle_first".tr);
  //     return;
  //   }

  //   if (vehicleImages.isEmpty) {
  //     customSnackBar(title: "add_vehicle_images".tr);
  //     return;
  //   }

  //   // For non-walking vehicles, validate vehicle number
  //   if (index != 0 && vehicleNumberController.text.trim().isEmpty) {
  //     customSnackBar(title: "please_enter_vehicle_number".tr);
  //     return;
  //   }

  //   // For non-walking vehicles, validate license images
  //   if (index != 0) {
  //     if (getFontLicensePath.isEmpty) {
  //       customSnackBar(title: "please_upload_front_license".tr);
  //       return;
  //     }
  //     if (getBackLicensePath.isEmpty) {
  //       customSnackBar(title: "please_upload_back_license".tr);
  //       return;
  //     }
  //   }

  //   addDriverVehicle();
  // }

  // Future<void> addDriverVehicle() async {
  //   debugPrint(
  //       '=========================Add Vehicle Detail =========================');
  //   isLoadingAdding(true);

  //   try {
  //     List<dio.MultipartFile> vehicleImagesList = [];
  //     for (int i = 0; i < vehicleImages.length; i++) {
  //       vehicleImagesList
  //           .add(await dio.MultipartFile.fromFile(vehicleImages[i].path));
  //     }

  //     Map<String, dynamic> formDataMap = {
  //       'vehicle_id': selectedVehicleId.value,
  //       'vehicle_number': vehicleNumberController.text.trim(),
  //       "vehicle_images[]": vehicleImagesList,
  //     };

  //     // Add license images only if they exist
  //     if (getFontLicensePath.isNotEmpty) {
  //       formDataMap["front_licence_image"] =
  //           await dio.MultipartFile.fromFile(getFontLicensePath);
  //     }

  //     if (getBackLicensePath.isNotEmpty) {
  //       formDataMap["back_licence_image"] =
  //           await dio.MultipartFile.fromFile(getBackLicensePath);
  //     }

  //     dio.FormData data = dio.FormData.fromMap(formDataMap);

  //     var response = await AuthRepository().addVehicleRepo(data);
  //     if (response == null) {
  //       customSnackBar(title: "Something went wrong, please try again".tr);
  //       return;
  //     }

  //     var jsonData = jsonDecode(response.toString());
  //     debugPrint('response from controller $jsonData');

  //     if (jsonData['status_code'] == 200) {
  //       final AuthModel authModel = AuthModel.fromJson(jsonData);
  //       AuthService.instance.clearAuth();
  //       AuthService.instance.setAuthModel(authModel);
  //       Get.toNamed(Routes.registerSuccess);
  //     } else {
  //       customSnackBar(
  //           title:
  //               jsonData['message']?.toString() ?? "Something went wrong".tr);
  //     }
  //   } catch (e) {
  //     debugPrint('Add Vehicle Error: $e');
  //     customSnackBar(title: "Something went wrong, please try again".tr);
  //   } finally {
  //     isLoadingAdding(false);
  //   }
  // }
// Updated AuthController Methods - Add these to your controller

// Variables to add in controller:
  RxBool showInsurance = true.obs;
  RxString insuranceImagePath = ''.obs;

// Getters and Setters
  bool get getShowInsurance => showInsurance.value;
  set setShowInsurance(bool value) => showInsurance.value = value;

  String get getInsuranceImagePath => insuranceImagePath.value;
  set setInsuranceImagePath(String value) => insuranceImagePath.value = value;

// Updated Validation Method
// Controller Variables (add these if not already present)
// RxInt selectedCategoryId = 0.obs;

// Updated Validation Method
void vehicleValidation(int vehicleIndex, int categoryIndex) {
  // Vehicle Type Validation
  if (selectedVehicleId.value == 0) {
    customSnackBar(title: "select_vehicle_first".tr);
    return;
  }

  // Vehicle Category Validation
  if (selectedCategoryId.value == 0) {
    customSnackBar(title: "please_select_vehicle_category".tr);
    return;
  }

  // Vehicle Images Validation
  if (vehicleImages.isEmpty) {
    customSnackBar(title: "add_vehicle_images".tr);
    return;
  }

  // For non-walking vehicles, validate vehicle number
  if (vehicleIndex != 0 && vehicleNumberController.text.trim().isEmpty) {
    customSnackBar(title: "please_enter_vehicle_number".tr);
    return;
  }

  // For non-walking vehicles, validate insurance image
  if (vehicleIndex != 0 && getInsuranceImagePath.isEmpty) {
    customSnackBar(title: "please_upload_insurance_image".tr);
    return;
  }

  // For non-walking vehicles, validate license images
  if (vehicleIndex != 0) {
    if (getFontLicensePath.isEmpty) {
      customSnackBar(title: "please_upload_front_license".tr);
      return;
    }
    if (getBackLicensePath.isEmpty) {
      customSnackBar(title: "please_upload_back_license".tr);
      return;
    }
  }

  addDriverVehicle();
}

// Updated API Method with Category
Future<void> addDriverVehicle() async {
  debugPrint('=========================Add Vehicle Detail =========================');
  isLoadingAdding(true);

  try {
    List<dio.MultipartFile> vehicleImagesList = [];
    for (int i = 0; i < vehicleImages.length; i++) {
      vehicleImagesList.add(await dio.MultipartFile.fromFile(vehicleImages[i].path));
    }

    Map<String, dynamic> formDataMap = {
      'vehicle_id': selectedVehicleId.value,
      'vehicle_category_id': selectedCategoryId.value, // Category ID added
      'vehicle_number': vehicleNumberController.text.trim(),
      "vehicle_images[]": vehicleImagesList,
    };

    // Add insurance image if it exists
    if (getInsuranceImagePath.isNotEmpty) {
      formDataMap["insurance_image"] =
          await dio.MultipartFile.fromFile(getInsuranceImagePath);
    }

    // Add license images only if they exist
    if (getFontLicensePath.isNotEmpty) {
      formDataMap["front_licence_image"] =
          await dio.MultipartFile.fromFile(getFontLicensePath);
    }

    if (getBackLicensePath.isNotEmpty) {
      formDataMap["back_licence_image"] =
          await dio.MultipartFile.fromFile(getBackLicensePath);
    }

    dio.FormData data = dio.FormData.fromMap(formDataMap);

    var response = await AuthRepository().addVehicleRepo(data);
    if (response == null) {
      customSnackBar(title: "Something went wrong, please try again".tr);
      return;
    }

    var jsonData = jsonDecode(response.toString());
    debugPrint('response from controller $jsonData');

    if (jsonData['status_code'] == 200) {
      final AuthModel authModel = AuthModel.fromJson(jsonData);
      AuthService.instance.clearAuth();
      AuthService.instance.setAuthModel(authModel);
      Get.toNamed(Routes.registerSuccess);
    } else {
      customSnackBar(
          title: jsonData['message']?.toString() ?? "Something went wrong".tr);
    }
  } catch (e) {
    debugPrint('Add Vehicle Error: $e');
    customSnackBar(title: "Something went wrong, please try again".tr);
  } finally {
    isLoadingAdding(false);
  }
}

  Future<void> updateVehicleDetails(
      String vehicleId, String vehicleNumber,String vehicleCategoryid) async {
    try {
      // Show loading
      Get.dialog(
        Center(child: customLoader(AppColors.PRIMARY_COLOR)),
        barrierDismissible: false,
      );

      List<dio.MultipartFile> vehicleImagesList = [];

      Map<String, dynamic> formDataMap = {};

      // Only add insurance image if user selected a new one

      if(vehicleCategoryid.isNotEmpty){
        formDataMap['vehicle_category_id']=vehicleCategoryid;
      }
      if (getInsuranceImagePath.isNotEmpty) {
        formDataMap["insurance_image"] =
            await dio.MultipartFile.fromFile(getInsuranceImagePath);
      }
      if (vehicleId.isNotEmpty) {
        formDataMap['vehicle_id'] = vehicleId;
      }
      if (vehicleNumber.isNotEmpty) {
        formDataMap['vehicle_number'] = vehicleNumber;
      }

      // Only add front license if user selected a new one
      if (getFontLicensePath.isNotEmpty) {
        formDataMap["front_licence_image"] =
            await dio.MultipartFile.fromFile(getFontLicensePath);
      }

      // Only add back license if user selected a new one
      if (getBackLicensePath.isNotEmpty) {
        formDataMap["back_licence_image"] =
            await dio.MultipartFile.fromFile(getBackLicensePath);
      }

      // If no images were selected, show message
      if (formDataMap.isEmpty) {
        Get.back(); // Close loading
        customSnackBar(title: "Please select at least one image to update".tr);
        return;
      }

      dio.FormData data = dio.FormData.fromMap(formDataMap);

      var response = await AuthRepository().updateVehicleRepo(data);

      Get.back(); // Close loading

      if (response == null) {
        customSnackBar(title: "Something went wrong, please try again".tr);
        return;
      }

      var jsonData = jsonDecode(response.toString());

      if (jsonData['status_code'] == 200) {
        customSnackBar(
          title: "Vehicle details updated successfully".tr,
          // isError: false,
        );

        // Clear selected images
        setInsuranceImagePath = '';
        setFontLicensePath = '';
        setBackLicensePath = '';

        // Refresh profile
        await getDriverProfile();

        // Exit edit mode
        // setState(() {
        //  isEditMode = false;
        // });
        update();
      } else {
        customSnackBar(
          title: jsonData['message']?.toString() ?? "Something went wrong".tr,
        );
      }
    } catch (e) {
      Get.back(); // Close loading
      debugPrint('Update Vehicle Error: $e');
      customSnackBar(title: "Something went wrong, please try again".tr);
    }
  }

  updateUserInfo() {
    if (UserData.instance.userData == null) {
      return;
    }
    firstNameController.text =
        UserData.instance.userData!.driver.firstName.toString();
    lastNameController.text =
        UserData.instance.userData!.driver.lastName.toString();
    emailController.text = UserData.instance.userData!.driver.email.toString();
    userProfileImage.value = UserData.instance.userData!.driver.profileImage;
  }

  /// Sign in with OTP (backend verification)
  signInWithOtp() async {
    debugPrint(
        '=========================Sign in with OTP=========================');
    isLoading(true);
    try {
      var token = await FirebaseMessaging.instance.getToken();
      // For phone-based login, use the regular login endpoint
      Map<String, String> data = {
        'email': loginEmailControler.text.trim(),
        'password': passwordController.text.trim(),
        'type': 'driver',
        'device_token': token.toString(),
      };

      debugPrint('Sending phone login request:');
      debugPrint('Phone: $getNumber');
      debugPrint('Phone length: ${getNumber.length}');
      // debugPrint('OTP as password: ${pinController.text.trim()}');
      // debugPrint('OTP length: ${pinController.text.trim().length}');
      debugPrint('Request data: $data');

      dio.Response? response = await AuthRepository().loginRepo(data);

      if (response == null) {
        //  debugPrint('Response is null - network error or request failed');
        // customSnackBar(
        //     title: 'Network error or authentication failed. Please try again.');
        return;
      }

      debugPrint('Raw response: ${response.toString()}');
      debugPrint('Response status code: ${response.statusCode}');

      var jsonData;
      try {
        jsonData = jsonDecode(response.toString());
      } catch (jsonError) {
        debugPrint('JSON decode error: $jsonError');
        debugPrint('Response data type: ${response.data.runtimeType}');
        // If response is already parsed
        if (response.data is Map) {
          jsonData = response.data;
        } else {
          throw 'Invalid response format';
        }
      }

      debugPrint('OTP verification response from controller: $jsonData');

      if (jsonData['status_code'] == 200) {
        // Check if token exists in response
        if (jsonData['data'] != null && jsonData['data']['token'] != null) {
          final String token = jsonData['data']['token'].toString();
          debugPrint(
              'Received token: ${token.substring(0, min(token.length, 20))}...');

          final AuthModel authModel = AuthModel.fromJson(jsonData);
          debugPrint('Creating AuthModel from response...');
          AuthService.instance.clearAuth();
          debugPrint('Cleared previous auth...');
          AuthService.instance.setAuthModel(authModel);
          debugPrint('Set new AuthModel...');
          debugPrint(
              'AuthService token after setting: ${AuthService.instance.userToken}');

          storageBox.write(StorageConstants.userToken, token);
          final storedToken = storageBox.read(StorageConstants.userToken);
          debugPrint(
              "Token stored successfully:: ${storedToken != null ? 'YES' : 'NO'}");
          debugPrint("Stored token value: $storedToken");

          if (storedToken == null) {
            debugPrint("ERROR: Token was not stored properly!");
            customSnackBar(title: 'Token storage failed. Please try again.');
            return;
          }

          // Verify AuthService has the data before proceeding
          if (AuthService.instance.authModel == null) {
            debugPrint("ERROR: AuthService.authModel is null after setting!");
            customSnackBar(title: 'Authentication data not set properly.');
            return;
          }

          debugPrint(
              "All checks passed, proceeding to checkLoginSignupStatus...");
          checkLoginSignupStatus();
          setNumber = '';
          pinController.text = '';
        } else {
          debugPrint('Error: No token found in OTP verification response');
          debugPrint('Response structure: $jsonData');
          customSnackBar(
              title: 'Authentication successful but no token received');
        }
      } else {
        debugPrint('Backend returned error: ${jsonData['message']}');
        String errorMessage = jsonData['message'] ?? 'Login failed';

        // Check for specific validation errors
        if (jsonData['errors'] != null) {
          if (jsonData['errors']['phone'] != null) {
            errorMessage = jsonData['errors']['phone'][0];
          } else if (jsonData['errors']['password'] != null) {
            errorMessage = jsonData['errors']['password'][0];
          }
        }

        customSnackBar(title: errorMessage);
      }
    } catch (e) {
      debugPrint('Sign in with OTP Error: $e');
      customSnackBar(title: 'Failed to sign in. Please try again.');
    } finally {
      isLoading(false);
    }
  }

  /// Update Firebase phone number with proper credential
  Future<void> updateFirebasePhoneNumber(PhoneAuthCredential credential) async {
    try {
      debugPrint('Updating Firebase phone number with credential...');
      final User? currentUser = FirebaseAuth.instance.currentUser;

      // Save the current token - we'll need it later
      final currentToken = storageBox.read(StorageConstants.userToken);
      debugPrint('Current token before Firebase update: $currentToken');

      if (currentUser != null) {
        // Update Firebase phone number
        await currentUser.updatePhoneNumber(credential);
        debugPrint('✅ Firebase phone number updated successfully');

        // Make sure we still have the token after Firebase update
        if (currentToken != null) {
          debugPrint('Ensuring token remains in storage after Firebase update');
          storageBox.write(StorageConstants.userToken, currentToken);

          // Also make sure AuthService has the token
          if (AuthService.instance.authModel?.data != null) {
            AuthService.instance.authModel!.data!.token = currentToken;
            debugPrint('Restored token in AuthService after Firebase update');
          }
        } else {
          debugPrint('⚠️ No token found before Firebase update!');
        }
      } else {
        debugPrint('⚠️ No current Firebase user found');
      }
    } catch (e) {
      debugPrint('❌ Error updating Firebase phone number: $e');
      // Don't throw error - this is not critical for backend authentication
    }
  }

  checkUserExist({bool isForgetPassword = false}) async {
    if (getNumber == null || getNumber!.isEmpty) {
      customSnackBar(title: 'Phone number is required');
      return;
    }

    try {
      isLoading(true);

      var response = await ApiManager().requestAPI(
        ApiConstant.check_user_exist,
        data: {'phone': getNumber!},
      );

      if (response != null) {
        var jsonData = jsonDecode(response.toString());
        if (jsonData['status_code'] == 200) {
          // User exists, send OTP
          await sendOtpWithPhone(isForgetPassword: isForgetPassword);
        } else {
          isLoading(false);
          appToastView(title: jsonData['message'].toString());
        }
      } else {
        isLoading(false);
      }
    } catch (e) {
      isLoading(false);
      debugPrint(e.toString());
    }
  }

  resetPassword() async {
    debugPrint(
        '==========================Reset Password=========================');
    isLoading(true);
    var response =
        await ApiManager().requestAPI(ApiConstant.forgot_password, data: {
    //  "phone": getNumber,
      "password": passwordController.text,
      'type':'driver',
      'email':emailController.text
      //    "type": "user"
    });
    var jsonData = jsonDecode(response.toString());
    debugPrint('response from controller $response');
    if (response != null) {
      if (jsonData["status_code"] == 200) {
        passwordController.clear();
        emailController.clear();
        confirmPasswordController.clear();
        for (var i = 0; i < 3; i++) {
          Get.back();
        }
        isLoading(false);
        update();
      } else {
        appToastView(title: jsonData['message'].toString());
        isLoading(false);
      }
    } else {
      isLoading(false);
    }
  }
}
