import 'package:webview_flutter/webview_flutter.dart';

import '../../../../utils/app_imports/app_imports.dart';

class StripeOnboardingWebView extends StatefulWidget {
  final String onboardingUrl;
  final String accountId;

  const StripeOnboardingWebView({
    Key? key,
    required this.onboardingUrl,
    required this.accountId,
  }) : super(key: key);

  @override
  State<StripeOnboardingWebView> createState() =>
      _StripeOnboardingWebViewState();
}

class _StripeOnboardingWebViewState extends State<StripeOnboardingWebView> {
  late WebViewController _controller;
  bool isLoading = true;
  double loadingProgress = 0;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              loadingProgress = progress / 100;
              isLoading = progress < 100;
            });
          },
          onPageStarted: (String url) {
            print('🌐 Loading: $url');
            _checkRedirectUrl(url);
          },
          onPageFinished: (String url) {
            print('✅ Loaded: $url');
            setState(() {
              isLoading = false;
            });
            _checkRedirectUrl(url);
          },
          onWebResourceError: (WebResourceError error) {
            print('❌ Error: ${error.description}');
            Get.snackbar(
              'Error',
              'Failed to load page: ${error.description}',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.onboardingUrl));
  }

  // Check if user completed onboarding or returned
  void _checkRedirectUrl(String url) {
    // Success URL check
    if (url.contains('/stripe/success') || url.contains('return_url')) {
      print('✅ Onboarding completed successfully!');
      Get.back(result: {'success': true, 'accountId': widget.accountId});

      Get.snackbar(
        'Success',
        'Bank account connected successfully!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    }

    // Refresh URL check (user cancelled or needs to retry)
    else if (url.contains('/stripe/refresh')) {
      print('⚠️ User needs to retry onboarding');
      Get.back(result: {'success': false, 'retry': true});

      // Get.snackbar(
      //   'Incomplete',
      //   'Please complete your bank details to continue',
      //   snackPosition: SnackPosition.TOP,
      //   backgroundColor: Colors.orange,
      //   colorText: Colors.white,
      //   duration: Duration(seconds: 3),
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Connect Bank Account'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            _showExitConfirmation();
          },
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),

          // Loading indicator
          if (isLoading)
            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: loadingProgress > 0 ? loadingProgress : null,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Loading Stripe...',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${(loadingProgress * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showExitConfirmation() {
    Get.dialog(
      AlertDialog(
        title: Text('Exit Setup?'),
        content: Text(
            'Are you sure you want to exit? Your bank details won\'t be saved.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back(); // Close dialog
              Get.back(result: {
                'success': false,
                'cancelled': true
              }); // Close WebView
            },
            child: Text('Exit', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
