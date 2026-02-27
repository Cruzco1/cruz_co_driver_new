import 'package:dropper/data/Repository/order_repo.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../Utils/app_imports/app_imports.dart';

class ContactUsController extends GetxController {
  Map<String, dynamic> contactUsData = {};
  late WebViewController webViewController;
  RxString privacyPolicy = ''.obs;
  RxString termsAndConditions = ''.obs;
  RxBool isLoading = true.obs;
  RxString errorMessage = ''.obs;
  RxBool isPrivacyPolicy = false.obs;
  RxBool isTermsAndConditions = false.obs;

  ContactUsController({required String screenType}) {
    isPrivacyPolicy.value = screenType == 'privacy';
    isTermsAndConditions.value = screenType == 'terms';
  }

  @override
  void onInit() {
    super.onInit();
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            isLoading.value = true;
          },
          onPageFinished: (String url) {
            isLoading.value = false;
          },
          onWebResourceError: (WebResourceError error) {
            errorMessage.value = 'Failed to load content: ${error.description}';
            isLoading.value = false;
          },
        ),
      )
      ..addJavaScriptChannel(
        'FlutterChannel',
        onMessageReceived: (JavaScriptMessage message) {
          Get.snackbar('WebView Message', message.message,
              snackPosition: SnackPosition.BOTTOM);
        },
      );

    loadContactUsData();
  }

  Future<void> loadContactUsData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await OrderRepository().policesRepo();
      final jsonData = jsonDecode(response.toString());

      if (jsonData['status_code'] == 200) {
        contactUsData = jsonData['data'] ?? {};
        privacyPolicy.value = contactUsData['privacy_policy']?.toString() ?? '';
        termsAndConditions.value =
            contactUsData['terms_conditions']?.toString() ?? '';

        // Basic HTML validation
        if (privacyPolicy.value.isNotEmpty &&
            !privacyPolicy.value.contains('<html')) {
          privacyPolicy.value =
              '<html lang=""><body>${privacyPolicy.value}</body></html>';
        }
        if (termsAndConditions.value.isNotEmpty &&
            !termsAndConditions.value.contains('<html')) {
          termsAndConditions.value =
              '<html lang=""><body>${termsAndConditions.value}</body></html>';
        }

        loadContentForCurrentScreen();
        debugPrint('Contact Us Data: $contactUsData');
      } else {
        throw Exception(
            'Failed to load contact us data: ${jsonData['message']}');
      }
    } catch (error) {
      errorMessage.value = 'Error loading contact us data: $error';
      debugPrint(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  void loadContentForCurrentScreen() {
    if (isPrivacyPolicy.value && privacyPolicy.value.isNotEmpty) {
      webViewController.loadHtmlString(privacyPolicy.value);
    } else if (isTermsAndConditions.value &&
        termsAndConditions.value.isNotEmpty) {
      webViewController.loadHtmlString(termsAndConditions.value);
    } else {
      errorMessage.value = isPrivacyPolicy.value
          ? 'Privacy policy content is empty'
          : 'Terms and conditions content is empty';
    }
  }

  Future<void> loadHtmlFromAssets(String assetPath) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      String htmlContent =
          await DefaultAssetBundle.of(Get.context!).loadString(assetPath);
      if (!htmlContent.contains('<html')) {
        htmlContent = '<html lang="eng"><body>$htmlContent</body></html>';
      }
      webViewController.loadHtmlString(htmlContent);
    } catch (error) {
      errorMessage.value = 'Error loading HTML from assets: $error';
      debugPrint(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }
}
