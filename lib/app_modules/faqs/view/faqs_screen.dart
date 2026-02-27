// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/payments/controller/driver_payments_controller.dart';
import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';
import '../../payments/controller/driver_payments_controller.dart';
import '../controller/faq_controller.dart';

class FAQsView extends StatelessWidget {
  final controller = Get.put(DriverPaymentsController());

  FAQsView({Key? key}) : super(key: key);
  final faqController = Get.put(FaqController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          top: false,
          left: false,
          right: true,
          child: Column(
            children: [
              PrimaryAppBar(
                isImage: false,
                title: 'faqs'.tr,
                isPrefix: true,
              ),
              Expanded(
                  child: SingleChildScrollView(
                child: Padding(
                  padding: AppPaddings.defaultPadding,
                  child: Column(
                    children: [
                      ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: faqController.faqsList.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          return Obx(() => myCard(
                                context: context,
                                question:
                                    '${faqController.faqsList[index]['question']}',
                                answer: index ==
                                            faqController.selectedIndex.value &&
                                        faqController.isExpanded.value
                                    ? '${faqController.faqsList[index]['answer']}'
                                    : '',
                                index: index,
                                onTap: () {
                                  faqController.selectedIndex.value = index;

                                  if (index ==
                                      faqController.selectedIndex.value) {
                                    faqController.isExpanded.toggle();
                                  } else {
                                    faqController.isExpanded.value = true;
                                  }
                                },
                              ));
                        },
                      ),
                    ],
                  ),
                ),
              ))
            ],
          )),
    );
  }

  Widget myCard({
    required BuildContext context,
    required String question,
    required String answer,
    required int index,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10.0, 22, 10, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // AppText(text: question,color: AppColors.BLACk.withOpacity(0.3),size: AppDimensions.FONT_SIZE_12,fontFamily: Weights.medium),

                    AppText(
                        text: question,
                        color: AppColors.BLACK,
                        size: AppDimensions.FONT_SIZE_16,
                        fontWeight: FontWeight.w700),
                    Padding(
                      padding: answer == ''
                          ? const EdgeInsets.only(top: 0)
                          : const EdgeInsets.only(top: 8.0, bottom: 8),
                      child: AppText(
                        text: answer,
                        color: AppColors.BLACK,
                        size: AppDimensions.FONT_SIZE_14,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                  onTap: onTap,
                  child: faqController.isExpanded.value &&
                          faqController.selectedIndex.value == index
                      ? Icon(
                          Icons.keyboard_arrow_up,
                          color: AppColors.BLACK,
                        )
                      : Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.BLACK,
                        )),
              // CircleAvatar(
              //     backgroundColor: AppColors.BLACk,
              //     radius: AppDimensions.FONT_SIZE_12,
              //     child: Icon(Icons.edit_outlined,color: AppColors.WHITE_COLOR,size: 15,))
            ],
          ),
        ),
      ),
    );
  }
}
