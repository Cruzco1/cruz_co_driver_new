import 'dart:io';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Utils/app_imports/app_imports.dart';
import '../../../data/services/auth_services.dart';
import '../../../utils/Widgets/help_taile.dart';
import '../../contact_us/view/privacy/privacy_policy.dart';
import '../../contact_us/view/terms_condition/term_condition.dart';
import '../../faqs/view/faqs_screen.dart';

class HelpView extends StatelessWidget {
  const HelpView({Key? key}) : super(key: key);

  // Method to open URL in WebView
  void _openWebView(BuildContext context, String url, String title) {
    Get.to(() => WebViewScreen(url: url, title: title));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.PRIMARY_COLOR,
        title: AppText(
          text: "Help".tr,
          size: AppDimensions.FONT_SIZE_20,
          fontWeight: FontWeight.w700,
          color: AppColors.WHITE_COLOR,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    vSizedBox(),
                    Row(
                      children: [
                        AppText(
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                            text:
                                'Hi ${AuthService.instance.authModel == null ? 'Guest' : AuthService.instance.authModel!.data?.firstName},',
                            size: AppDimensions.FONT_SIZE_22,
                            fontWeight: FontWeight.w700),
                        AppText(
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                            text: 'how_can_we_help'.tr,
                            size: AppDimensions.FONT_SIZE_22,
                            fontWeight: FontWeight.w700),
                      ],
                    ),
                    vSizedBox(height: 8),
                    AppText(
                      maxLines: 2,
                      text: 'how_can_we_help_des'.tr,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      overflow: TextOverflow.ellipsis,
                    ),
                    vSizedBox(),

                    // WhatsApp Help
                    InkWell(
                        onTap: () async {
                          _openWebView(
                              context,
                              'https://cruzcoservices.com/contact-us/',
                              'Contact Us');
                        },
                        child: helpTail(
                            AppImages.helpIcon, "Help".tr, "help_des".tr)),

                    // Contact Us - Opens in WebView
                    // InkWell(
                    //   onTap: () {
                    //     _openWebView(
                    //         context,
                    //         'https://cruzcoservices.com/contact-us/',
                    //         'Contact Us');
                    //   },
                    //   child: helpTail(AppImages.helpIcon, "Contact Us".tr,
                    //       "contact_us_help_des".tr),
                    // ),

                    // FAQs
                    // InkWell(
                    //   onTap: () {
                    //     Get.to(() => FAQsView());
                    //   },
                    //   child: helpTail(
                    //       AppImages.faqSvg, "faqs_help".tr, "faqs_help_des".tr),
                    // ),

                    // Terms & Conditions - Opens in WebView
                    InkWell(
                      onTap: () {
                        _openWebView(
                            context,
                            'https://cruzcoservices.com/terms-of-use/',
                            'Terms & Conditions');
                      },
                      child: helpTail(
                          AppImages.termsCondition,
                          "terms_condition_help".tr,
                          "terms_condition_help_des".tr),
                    ),

                    // Privacy Policy - Opens in WebView
                    InkWell(
                      onTap: () {
                        _openWebView(
                            context,
                            'https://cruzcoservices.com/privacy-policy/',
                            'Privacy Policy');
                      },
                      child: helpTail(
                          AppImages.privacyPolicy,
                          "privacy_policy_help".tr,
                          "privacy_policy_help_des".tr),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// WebView Screen
class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const WebViewScreen({
    Key? key,
    required this.url,
    required this.title,
  }) : super(key: key);

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late WebViewController controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            appToastView(title: "Error loading page");
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.PRIMARY_COLOR,
        title: AppText(
          text: widget.title,
          size: AppDimensions.FONT_SIZE_18,
          fontWeight: FontWeight.w700,
          color: AppColors.WHITE_COLOR,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.WHITE_COLOR),
          onPressed: () => Get.back(),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: controller),
          if (isLoading)
            Center(
              child: CircularProgressIndicator(
                color: AppColors.PRIMARY_COLOR,
              ),
            ),
        ],
      ),
    );
  }
}
