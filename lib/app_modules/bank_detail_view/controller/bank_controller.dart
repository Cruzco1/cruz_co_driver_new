import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/app_modules/bank_detail_view/model/bank_model.dart';
import 'package:dropper/data/Repository/auth_repo.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dropper/data/data_sources/remote/api_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/services/auth_services.dart';

class BankController extends GetxController {
  var isLoading = false.obs;
  
 
  static String get STRIPE_KEY => kDebugMode
      ? dotenv.env['STRIPE_PUBLICE_KEY_TEST'] ?? ''
      : dotenv.env['STRIPE_PUBLICE_KEY_LIVE'] ?? '';

  static String get STRIPE_SECRET => kDebugMode
      ? dotenv.env['STRIPE_SECRET_KEY_TEST'] ?? ''
      : dotenv.env['STRIPE_SECRET_KEY_LIVE'] ?? '';
  var baseUrl = 'https://api.stripe.com/v1';
  var requestHeaders = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Authorization': 'Bearer $STRIPE_SECRET',
  };

  TextEditingController bankHolderNameController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController bankAccountController = TextEditingController();
  TextEditingController bankRoutingController = TextEditingController();

  var driverBanks = <BankData>[].obs;
  var isGettingBank = false.obs;

  @override
  void onInit() {
    super.onInit();
    
 //   checkStripeAccountStatus();
  }

  // ==========================================
  // STRIPE CONNECTED ACCOUNT IMPLEMENTATION
  // ==========================================

  /// Get stored Stripe Account ID
  String? getStripeAccountId() {
    return storageBox.read('stripe_account_id');
  }

  /// Save Stripe Account ID
  void saveStripeAccountId(String accountId) {
    storageBox.write('stripe_account_id', accountId);
  }

  /// Main function: Create Connected Account & Redirect
  // Future<void> createStripeConnectAccount() async {
  //   try {
  //     isLoading.value = true;

  //     var response = await ApiManager()
  //         .requestAPI('/strip_connected_account', method: APIMethod.get);

  //     // String? accountId = getStripeAccountId();

  //     // // Step 1: Create or use existing account
  //     // if (accountId == null || accountId.isEmpty) {
  //     debugPrint('📝 Creating new Stripe Connected Account...  $response');



  //     //   final accountResponse = await _createConnectedAccount(
  //     //     email: AuthService.instance.driverEmail ?? 'driver@example.com',
  //     //     country: 'US',
  //     //   );

  //     //   if (accountResponse == null || accountResponse['id'] == null) {
  //     //     throw Exception(
  //     //         'Failed to create Stripe account. Please check your Stripe configuration.');
  //     //   }

  //     //   accountId = accountResponse['id'];
  //     //   saveStripeAccountId(accountId.toString());
  //     //   debugPrint('✅ Stripe Connected Account created: $accountId');
  //     // } else {
  //     //   debugPrint('📌 Using existing account: $accountId');
  //     // }

  //     // // Step 2: Create Account Link for onboarding
  //     // debugPrint('🔗 Creating account link...');

  //     // final linkResponse = await _createAccountLink(
  //     //   accountId: accountId.toString(),
  //     //   refreshUrl: 'https://com.drive.cruzco/stripe/refresh',
  //     //   returnUrl: 'https://com.drive.cruzco/stripe/success',
  //     // );

  //     // if (linkResponse == null || linkResponse['url'] == null) {
  //     //   throw Exception('Failed to create account link. Please try again.');
  //     // }

  //     // final onboardingUrl = linkResponse['url'];
  //     // debugPrint('🌐 Onboarding URL: $onboardingUrl');

  //     // // Step 3: Open URL in browser
  //     // await _launchStripeOnboarding(onboardingUrl);

  //     // // Step 4: Show success message
  //     // // Get.snackbar(
  //     // //   'Setup Started',
  //     // //   kDebugMode
  //     // //       ? 'Test Mode: Use test phone number 000-000-0000'
  //     // //       : 'Please complete bank setup in the browser',
  //     // //   snackPosition: SnackPosition.TOP,
  //     // //   backgroundColor: Colors.blue,
  //     // //   colorText: Colors.white,
  //     // //   duration: Duration(seconds: 5),
  //     // // );

  //     // // Wait a bit then check status
  //     // Future.delayed(Duration(seconds: 5), () {
  //     //   checkStripeAccountStatus();
  //     // });
  //   } catch (e) {
  //     debugPrint('❌ Error: $e');

  //     String errorMessage = e.toString();
  //     if (errorMessage.contains('test')) {
  //       errorMessage =
  //           'Test Mode Error: Please use Stripe test credentials or switch to production mode';
  //     }

  //     Get.snackbar(
  //       'Error',
  //       errorMessage,
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //       duration: Duration(seconds: 5),
  //     );
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';

Future<void> createStripeConnectAccount() async {
  try {
    isLoading.value = true;

    // Step 1: Call your API
    final response = await ApiManager()
        .requestAPI('/strip_connected_account', method: APIMethod.get);

    debugPrint('📝 Stripe API Response: ${response.data}');

    // Step 2: Extract URL from response
    final onboardingUrl = response.data['data'];

    if (onboardingUrl == null || onboardingUrl.isEmpty) {
      throw Exception('Stripe onboarding URL not found in response.');
    }

    debugPrint('🌐 Onboarding URL: $onboardingUrl');

    // Step 3: Launch the Stripe onboarding link
    await _launchStripeOnboarding(onboardingUrl);

  } catch (e) {
    debugPrint('❌ Error: $e');

    String errorMessage = e.toString();
    if (errorMessage.contains('test')) {
      errorMessage =
          'Test Mode Error: Please use Stripe test credentials or switch to production mode';
    }

    Get.snackbar(
      'Error',
      errorMessage,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 5),
    );
  } finally {
    isLoading.value = false;
  }
}

/// 🔗 Helper function to launch Stripe onboarding link
Future<void> _launchStripeOnboarding(String url) async {
  final Uri uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw Exception('Could not launch $url');
  }
}


  /// Create Stripe Connected Account
  Future<Map<String, dynamic>?> _createConnectedAccount({
    required String email,
    required String country,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/accounts'),
        headers: requestHeaders,
        body: {
          'type': 'express',
          'country': country,
          'email': email,
          'capabilities[card_payments][requested]': 'true',
          'capabilities[transfers][requested]': 'true',
          'business_type': 'individual',
          'tos_acceptance[service_agreement]': 'recipient',
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        debugPrint('Error creating account: ${response.body}');
        return null;
      }
    } catch (e) {
      debugPrint('Exception creating account: $e');
      return null;
    }
  }

  /// Create Account Link for onboarding
  Future<Map<String, dynamic>?> _createAccountLink({
    required String accountId,
    required String refreshUrl,
    required String returnUrl,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/account_links'),
        headers: requestHeaders,
        body: {
          'account': accountId,
          'refresh_url': refreshUrl,
          'return_url': returnUrl,
          'type': 'account_onboarding',
          'collect': 'eventually_due',
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        debugPrint('Error creating link: ${response.body}');
        return null;
      }
    } catch (e) {
      debugPrint('Exception creating link: $e');
      return null;
    }
  }

  /// Launch Stripe onboarding URL in browser
  // Future<void> _launchStripeOnboarding(String url) async {
  //   final Uri uri = Uri.parse(url);

  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(
  //       uri,
  //       mode: LaunchMode.externalApplication,
  //     );
  //   } else {
  //     throw Exception('Could not launch URL');
  //   }
  // }

  /// Check Stripe Account Status
  Future<void> checkStripeAccountStatus() async {
    try {
      final accountId = getStripeAccountId();

      if (accountId == null || accountId.isEmpty) {
        debugPrint('⚠️ No Stripe account found');
        return;
      }

      isLoading.value = true;
      debugPrint('🔍 Checking account status...');

      final response = await http.get(
        Uri.parse('$baseUrl/accounts/$accountId'),
        headers: requestHeaders,
      );

      if (response.statusCode == 200) {
        final accountData = json.decode(response.body);

        final chargesEnabled = accountData['charges_enabled'] ?? false;
        final payoutsEnabled = accountData['payouts_enabled'] ?? false;
        final detailsSubmitted = accountData['details_submitted'] ?? false;

        debugPrint('💳 Charges: $chargesEnabled');
        debugPrint('💰 Payouts: $payoutsEnabled');
        debugPrint('📋 Details: $detailsSubmitted');

        if (chargesEnabled && payoutsEnabled) {
          Get.snackbar(
            'Success',
            'Your bank account is fully active!',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: Duration(seconds: 3),
          );
        } else if (detailsSubmitted) {
          Get.snackbar(
            'Pending',
            'Bank details under review',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
            duration: Duration(seconds: 3),
          );
        }
      }
    } catch (e) {
      debugPrint('❌ Error checking status: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> initStripe() async {
    Stripe.publishableKey = STRIPE_KEY;
//     // await Stripe.instance.applySettings();
  }

  /// Launch Stripe onboarding URL in browser
  // Future<void> _launchStripeOnboarding(String url) async {
  //   final Uri uri = Uri.parse(url);

  //   if (await canLaunchUrl(uri)) {
  //     await launchUrl(
  //       uri,
  //       mode: LaunchMode.externalApplication,
  //     );
  //   } else {
  //     throw Exception('Could not launch URL');
  //   }
  // }

  // /// Check Stripe Account Status
  // Future<void> checkStripeAccountStatus() async {
  //   try {
  //     final accountId = getStripeAccountId();

  //     if (accountId == null || accountId.isEmpty) {
  //       debugPrint('⚠️ No Stripe account found');
  //       return;
  //     }

  //     isLoading.value = true;
  //     debugPrint('🔍 Checking account status...');

  //     final response = await http.get(
  //       Uri.parse('$baseUrl/accounts/$accountId'),
  //       headers: requestHeaders,
  //     );

  //     if (response.statusCode == 200) {
  //       final accountData = json.decode(response.body);

  //       final chargesEnabled = accountData['charges_enabled'] ?? false;
  //       final payoutsEnabled = accountData['payouts_enabled'] ?? false;
  //       final detailsSubmitted = accountData['details_submitted'] ?? false;

  //       debugPrint('💳 Charges: $chargesEnabled');
  //       debugPrint('💰 Payouts: $payoutsEnabled');
  //       debugPrint('📋 Details: $detailsSubmitted');

  //       if (chargesEnabled && payoutsEnabled) {
  //         Get.snackbar(
  //           'Success',
  //           'Your bank account is fully active!',
  //           snackPosition: SnackPosition.TOP,
  //           backgroundColor: Colors.green,
  //           colorText: Colors.white,
  //           duration: Duration(seconds: 3),
  //         );
  //       } else if (detailsSubmitted) {
  //         Get.snackbar(
  //           'Pending',
  //           'Bank details under review',
  //           snackPosition: SnackPosition.TOP,
  //           backgroundColor: Colors.orange,
  //           colorText: Colors.white,
  //           duration: Duration(seconds: 3),
  //         );
  //       }
  //     }
  //   } catch (e) {
  //     debugPrint('❌ Error checking status: $e');
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  // ==========================================
  // OLD BANK DETAIL METHODS (Keep as backup)
  // ==========================================

  bankDetailValidation() {
    if (bankHolderNameController.text.isEmpty &&
        bankNameController.text.isEmpty &&
        bankAccountController.text.isEmpty &&
        bankRoutingController.text.isEmpty) {
      customSnackBar(title: 'allFieldsAreRequired'.tr);
      return;
    } else if (bankHolderNameController.text.isEmpty) {
      customSnackBar(title: 'bank_account_holder_name_required'.tr);
      return;
    } else if (bankNameController.text.isEmpty) {
      customSnackBar(title: 'bank_name_required'.tr);
      return;
    } else if (bankAccountController.text.isEmpty) {
      customSnackBar(title: 'bank_account_number_required'.tr);
      return;
    } else if (bankRoutingController.text.isEmpty) {
      customSnackBar(title: 'bank_routing_number_required'.tr);
      return;
    } else {
      addBankDetail();
    }
  }

  addBankDetail() async {
    debugPrint(
        '=========================Add Driver Account =========================');
    isLoading(true);
    try {
      Map<String, String> data = {
        'routing_number': bankRoutingController.text.trim(),
        'account_holder_name': bankAccountController.text.trim(),
        'account_number': bankAccountController.text.trim(),
        'bank_name': bankNameController.text.trim(),
      };
      dio.Response? response = await AuthRepository().addBankDetailRepo(data);

      if (response == null) {
        customSnackBar(title: 'Network error. Failed to register.');
        return;
      }

      var jsonData = jsonDecode(response.toString());
      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        Get.back();
        bankRoutingController.clear();
        bankAccountController.clear();
        bankNameController.clear();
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

  Future<Map<String, dynamic>> createCustomerOnStripe({
    required String name,
    required String email,
  }) async {
    final customerCreationResponse = await apiService(
      endpoint: 'customers',
      requestMethod: ApiServiceMethodType.post,
      requestBody: {
        'name': name,
        'email': email,
      },
    );
    debugPrint("Customer creation response $customerCreationResponse");
    return customerCreationResponse;
  }

 // Updated getBackDetail method in BankController

getBackDetail({bool loading = true}) async {
  debugPrint('=========================Get Driver Bank Details=========================');
  isGettingBank(loading);
  
  try {
    var response = await ApiManager().requestAPI(
      ApiConstant.onboarding_url,
      method: APIMethod.get,
    );
    
    debugPrint('📦 Bank Detail Response: $response');
    if(response==null){
      driverBanks.clear();
      isGettingBank(false);
      return;
    }
    
    var jsonData = jsonDecode(response.toString());
    debugPrint('📄 Parsed JSON: $jsonData');

    // Check if response has 'status' field (new API format)
    if (jsonData['status'] == true) {
      isGettingBank(false);
      
      // Parse the new bank model
      final BankModel bankModel = BankModel.fromJson(jsonData);
      
      if (bankModel.bankAccounts != null && bankModel.bankAccounts!.isNotEmpty) {
        driverBanks.value = bankModel.bankAccounts!;
        debugPrint('✅ ${driverBanks.length} bank account(s) loaded successfully');
      } else {
        // Explicitly clear the list if no accounts
        driverBanks.clear();
        debugPrint('⚠️ No bank accounts found in response - list cleared');
      }
    } 
    // Fallback for old API format with status_code
    else if (jsonData['status_code'] == 200) {
      isGettingBank(false);
      
      if (jsonData['data'] != null) {
        try {
          final BankModel bankModel = BankModel.fromJson(jsonData['data']);
          if (bankModel.bankAccounts != null && bankModel.bankAccounts!.isNotEmpty) {
            driverBanks.value = bankModel.bankAccounts!;
            debugPrint('✅ Bank details loaded (old format): ${driverBanks.length} accounts');
          } else {
            driverBanks.clear();
            debugPrint('⚠️ No bank accounts in data - list cleared');
          }
        } catch (e) {
          debugPrint('❌ Error parsing bank model: $e');
          driverBanks.clear();
        }
      } else {
        // If data is null or empty, clear the list
        driverBanks.clear();
        debugPrint('⚠️ No data in response - list cleared');
      }
    } 
    // Handle case where API returns empty array or null
    else if (jsonData['bank_accounts'] != null) {
      isGettingBank(false);
      List? accounts = jsonData['bank_accounts'];
      if (accounts != null && accounts.isNotEmpty) {
        try {
          final BankModel bankModel = BankModel.fromJson(jsonData);
          driverBanks.value = bankModel.bankAccounts ?? [];
          debugPrint('✅ Bank accounts loaded from bank_accounts field: ${driverBanks.length}');
        } catch (e) {
          debugPrint('❌ Error parsing from bank_accounts: $e');
          driverBanks.clear();
        }
      } else {
        driverBanks.clear();
        debugPrint('⚠️ bank_accounts is empty - list cleared');
      }
    }
    else {
      isGettingBank(false);
      driverBanks.clear();
      debugPrint('❌ Unexpected response format - list cleared');
    }
  } catch (e) {
    debugPrint('❌ Error getting bank details: $e');
    driverBanks.clear();
  } finally {
    isGettingBank(false);
  }
}

deleteBank({bool loading = true}) async {
  debugPrint('=========================Delete Bank Account=========================');
  isLoading.value = true;
  isGettingBank(loading);
  
  try {
    var response = await ApiManager().requestAPI(
      '/delete_stripe_account',
      method: APIMethod.get,
    );
    
    debugPrint('📦 Delete Response: $response');
    
    if (response == null) {
      customSnackBar(
        title: 'Failed to delete bank account. Please try again.',
      );
      return;
    }
    
    var jsonData = jsonDecode(response.toString());
    debugPrint('📄 Parsed JSON: $jsonData');

    // Check for both response formats
    bool isSuccess = false;
    if (jsonData['status_code'] == 200 || 
        jsonData['status'] == true ||
        (jsonData['message'] != null && jsonData['message'].toString().toLowerCase().contains('success'))) {
      isSuccess = true;
    }

    if (isSuccess) {
      customSnackBar(
        title: 'Bank account deleted successfully',
      );
      
      // Wait a moment for backend to process the deletion
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Refresh bank list from API - this should return empty or updated list
      await getBackDetail(loading: false);
      
      // Ensure the UI updates by triggering a rebuild
      driverBanks.refresh();
      
    } else {
      String errorMessage = jsonData['message']?.toString() ?? 
                           jsonData['error']?.toString() ?? 
                           'Failed to delete bank account';
      customSnackBar(
        title: errorMessage,
      );
    }
  } catch (e) {
    debugPrint('❌ Error deleting bank: $e');
    customSnackBar(
      title: 'Error deleting bank account: ${e.toString()}',
    );
  } finally {
    isLoading.value = false;
    isGettingBank(false);
  }
}

// Helper method to check if driver has any bank accounts
bool hasBankAccounts() {
  return driverBanks.isNotEmpty;
}

// Get default bank account
BankData? getDefaultBank() {
  try {
    return driverBanks.firstWhere((bank) => bank.checkDefault());
  } catch (e) {
    return driverBanks.isNotEmpty ? driverBanks.first : null;
  }
}
  Future<void> setAsDefaultAPI(String id) async {
    try {
      dio.Response response = await AuthRepository().setDefaultBankRepo(id);
      var jsonData = jsonDecode(response.toString());

      if (jsonData['status_code'] == 200) {
        getBackDetail(loading: false);
      } else {
        customSnackBar(title: jsonData.message.toString());
      }
    } catch (e) {
      debugPrint('Set default : $e');
    }
  }

  Future<void> deleteItemAPI(String id) async {
    try {
      dio.Response response = await AuthRepository().deleteBankRepo(id);
      var jsonData = jsonDecode(response.toString());

      if (jsonData['status_code'] == 200) {
        getBackDetail(loading: false);
      } else {
        customSnackBar(title: jsonData.message.toString());
      }
    } catch (e) {
      debugPrint('Delete bank : $e');
    }
  }

  apiService({
    required ApiServiceMethodType requestMethod,
    required String endpoint,
    Map<String, dynamic>? requestBody,
  }) async {
    final requestUrl = '$baseUrl/$endpoint';

    // +++++++++++++++++
    // ++ GET REQUEST ++
    // +++++++++++++++++

    if (requestMethod == ApiServiceMethodType.get) {
      try {
        final requestResponse = await http.get(
          Uri.parse(requestUrl),
          headers: requestHeaders,
        );

        if (requestResponse.statusCode == 200) {
          return json.decode(requestResponse.body);
        }
      } catch (err) {
        debugPrint("Error: $err");
      }
    }

    if (requestMethod == ApiServiceMethodType.delete) {
      try {
        final requestResponse = await http.delete(
          Uri.parse(requestUrl),
          headers: requestHeaders,
        );

        if (requestResponse.statusCode == 200) {
          return json.decode(requestResponse.body);
        }
      } catch (err) {
        debugPrint("Error: $err");
      }
    }

    // ++++++++++++++++++
    // ++ POST REQUEST ++
    // ++++++++++++++++++
    try {
      final requestResponse = await http.post(
        Uri.parse(requestUrl),
        headers: requestHeaders,
        body: requestBody,
      );

      return json.decode(requestResponse.body);
    } catch (err) {
      debugPrint("Error: $err");
    }

    return null;
  }
}

enum ApiServiceMethodType {
  get,
  post,
  delete,
}