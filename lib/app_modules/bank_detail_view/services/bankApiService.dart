import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../utils/app_imports/app_imports.dart';
import 'package:http/http.dart' as http;

import '../controller/bank_controller.dart';
class StripeApiService {
  // Stripe API base URL
  static const String STRIPE_BASE_URL = 'https://api.stripe.com/v1';

  // ⚠️ IMPORTANT: Yeh aapki Stripe SECRET key hai
  // Production mein isko secure rakhein, preferably backend se call karein
  static String get STRIPE_SECRET_KEY => kDebugMode
      ? dotenv.env['STRIPE_SECRET_KEY_TEST'] ?? ''
      : dotenv.env['STRIPE_SECRET_KEY_LIVE'] ?? '';
  // Create Stripe Connect Account
  static Future<Map<String, dynamic>> createConnectAccount({
    required String email,
    String country = 'US',
  }) async {
    try {
      final url = Uri.parse('$STRIPE_BASE_URL/accounts');

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $STRIPE_SECRET_KEY',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'type': 'express',
          'country': country,
          'email': email,
          'capabilities[card_payments][requested]': 'true',
          'capabilities[transfers][requested]': 'true',
          'business_type': 'individual',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Stripe API Error: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating Stripe account: $e');
    }
  }

  // Create Account Link for onboarding
  static Future<Map<String, dynamic>> createAccountLink({
    required String accountId,
    required String refreshUrl,
    required String returnUrl,
  }) async {
    try {
      final url = Uri.parse('$STRIPE_BASE_URL/account_links');

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $STRIPE_SECRET_KEY',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'account': accountId,
          'refresh_url': refreshUrl,
          'return_url': returnUrl,
          'type': 'account_onboarding',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Stripe API Error: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating account link: $e');
    }
  }

  // Retrieve Account Status
  static Future<Map<String, dynamic>> getAccountStatus({
    required String accountId,
  }) async {
    try {
      final url = Uri.parse('$STRIPE_BASE_URL/accounts/$accountId');

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $STRIPE_SECRET_KEY',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Stripe API Error: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error fetching account status: $e');
    }
  }
}

// UI Widget
// Widget buildAddBankButton() {
//   final controller = Get.put(BankController());

//   return Padding(
//     padding: AppPaddings.horizontal,
//     child: Obx(
//       () => controller.isLoading.value
//           ? Center(child: CircularProgressIndicator())
//           : AppButton(
//               buttonWidth: Get.width,
//               buttonName: "add_bank".tr,
//               buttonColor: AppColors.PRIMARY_COLOR,
//               textColor: AppColors.WHITE_COLOR,
//               onTap: () async {
//                 // Create account -> Get link -> Redirect
//                 await controller.createStripeConnectAccount();
//               },
//             ),
//     ),
//   );
// }
