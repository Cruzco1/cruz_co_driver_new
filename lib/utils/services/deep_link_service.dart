import 'package:app_links/app_links.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../app_modules/bank_detail_view/controller/bank_controller.dart';
import '../../config/binding_routing/app_pages.dart';

class DeepLinkService {
  static final DeepLinkService instance = DeepLinkService._internal();
  factory DeepLinkService() => instance;
  DeepLinkService._internal();

  final AppLinks _appLinks = AppLinks();
  bool _isInitialized = false;

  /// Initialize deep link listener
  void initialize() {
    if (_isInitialized) return;
    _isInitialized = true;

    // Handle initial link (if app was opened via deep link)
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) {
        _handleDeepLink(uri);
      }
    });

    // Listen for deep links while app is running
    _appLinks.uriLinkStream.listen(
      (uri) {
        _handleDeepLink(uri);
      },
      onError: (err) {
        debugPrint('❌ Deep link error: $err');
      },
    );

    debugPrint('✅ Deep link service initialized');
  }

  /// Handle deep link URLs
  void _handleDeepLink(Uri uri) {
    debugPrint('🔗 Deep link received: $uri');

    // Handle Stripe redirect
    if (uri.scheme == 'cruzo' && uri.host == 'stripe') {
      _handleStripeDeepLink(uri);
    }
  }

  /// Handle Stripe-specific deep links
  void _handleStripeDeepLink(Uri uri) {
    debugPrint('💳 Stripe deep link: $uri');

    try {
      // Get BankController instance
      BankController? bankController;
      try {
        bankController = Get.find<BankController>();
      } catch (e) {
        debugPrint('⚠️ BankController not found, creating new instance');
        bankController = Get.put(BankController());
      }

      // Check if path indicates success
      if (uri.pathSegments.contains('success') || 
          uri.queryParameters['status'] == 'success') {
        debugPrint('✅ Stripe onboarding completed successfully');

      // Clear the flag
      try {
        final storage = GetStorage();
        storage.write('stripe_onboarding_started', false);
      } catch (e) {
        debugPrint('⚠️ Could not write to storage: $e');
      }

        // Refresh bank details after a short delay
        Future.delayed(const Duration(milliseconds: 500), () {
          bankController?.getBackDetail(loading: false);
        });

        // Show success message
        Get.snackbar(
          'Success',
          'Bank account connected successfully!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
          duration: const Duration(seconds: 3),
        );

        // Navigate to bank detail view if not already there
        final currentRoute = Get.currentRoute;
        if (!currentRoute.contains('bankDetailView')) {
          Future.delayed(const Duration(milliseconds: 800), () {
            try {
              Get.toNamed(Routes.bankDetailView);
            } catch (e) {
              debugPrint('⚠️ Could not navigate to bank detail view: $e');
            }
          });
        }
      } else if (uri.pathSegments.contains('cancel') ||
                 uri.queryParameters['status'] == 'cancel') {
        debugPrint('❌ Stripe onboarding cancelled');

        Get.snackbar(
          'Cancelled',
          'Bank account setup was cancelled',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      debugPrint('❌ Error handling Stripe deep link: $e');
    }
  }
}

