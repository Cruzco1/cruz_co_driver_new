import 'package:webview_flutter/webview_flutter.dart';

import '../../../../Utils/Loader/app_loader.dart';
import '../../../../Utils/app_imports/app_imports.dart';
import '../../controller/contact_us_controller.dart';

class TermCondition extends StatelessWidget {
  const TermCondition({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ContactUsController(
      screenType: 'terms',
    ));
    return Scaffold(
      appBar: AppBar(
        title: Text('Terms & Conditions'),
        backgroundColor: AppColors.PRIMARY_COLOR,
      ),
      body: SafeArea(
        child: Obx(() {
          // Show loading indicator while fetching data or HTML
          if (controller.isLoading.value &&
              controller.isTermsAndConditions.value == true) {
            return Center(
              child: customLoader(
                AppColors.PRIMARY_COLOR,
              ),
            );
          }
          // Show error message if there's an error
          if (controller.errorMessage.value.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Get.snackbar(
                'Error',
                controller.errorMessage.value,
                snackPosition: SnackPosition.BOTTOM,
                duration: const Duration(seconds: 3),
              );
            });
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [


                  Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.loadContactUsData,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          // Show WebView with the loaded HTML content
          return WebViewWidget(controller: controller.webViewController);
        }),
      ),
    );
  }
}
