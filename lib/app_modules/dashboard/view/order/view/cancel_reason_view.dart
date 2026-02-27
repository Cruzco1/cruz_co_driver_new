// ignore_for_file: must_be_immutable

// import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:get/get.dart';

import '../../../../../Utils/Loader/app_loader.dart';
import '../../../../../utils/Widgets/customSnakbar.dart';
import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../order_detail/controller/order_detail_controller.dart';
import '../../../controller/dashboard_controller.dart';

class CancelReasonView extends StatelessWidget {
  var data;

  final controller = Get.put(OrderDetailController());
  final dashboardController = Get.put(DashboardController());
  TextEditingController reasonController = TextEditingController();

  CancelReasonView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return controller.isLoading.isTrue
            ? customLoader(AppColors.PRIMARY_COLOR)
            : SafeArea(
                top: false,
                child: Column(
                  children: [
                    PrimaryAppBar(
                      title: 'Cancel_Reason'.tr,
                      isImage: false,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: AppPaddings.defaultPadding,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                  text: 'select_any_reason'.tr,
                                  size: AppDimensions.FONT_SIZE_18,
                                  fontWeight: FontWeight.w600),
                              vSizedBox(),
                              ListView.builder(
                                  itemCount: controller.reasons.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return InkWell(
                                      onTap: () {
                                        controller.updateReason(
                                          controller.reasons[index].reason,
                                        );
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8.0),
                                        child: Row(
                                          children: [
                                            Obx(() {
                                              return Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        AppBorderRadius
                                                            .BORDER_RADIUS_20,
                                                    border: Border.all(
                                                      color: controller
                                                                  .reasonType
                                                                  .value ==
                                                              controller
                                                                  .reasons[
                                                                      index]
                                                                  .reason
                                                          ? AppColors
                                                              .PRIMARY_COLOR
                                                          : AppColors.GRAY,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            2.0),
                                                    child: Container(
                                                      height: 10,
                                                      width: 10,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            AppBorderRadius
                                                                .BORDER_RADIUS_05,
                                                        color: controller
                                                                    .reasonType
                                                                    .value ==
                                                                controller
                                                                    .reasons[
                                                                        index]
                                                                    .reason
                                                            ? AppColors
                                                                .PRIMARY_COLOR
                                                            : AppColors
                                                                .TRANSPARENT_COLOR,
                                                      ),
                                                    ),
                                                  ));
                                            }),
                                            hSizedBox(),
                                            AppText(
                                              text: controller
                                                  .reasons[index].reason,
                                              fontWeight: FontWeight.w500,
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                              vSizedBox(),
                              AppText(
                                  text: 'other_reason'.tr,
                                  size: 18,
                                  fontWeight: FontWeight.w600),
                              vSizedBox(height: Get.height * 0.01),
                              AppTextField(
                                hint: "other_reason_hint".tr,
                                borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                                controller: reasonController,
                                onChanged: (val) {
                                  controller.updateReason(val);
                                },
                              ),
                              vSizedBox(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: AppPaddings.defaultPadding,
                      child: Obx(() {
                        return dashboardController.isLoading.isTrue
                            ? customLoader(AppColors.PRIMARY_COLOR)
                            : AppButton(
                                buttonWidth: Get.width,
                                buttonName: 'Cancel'.tr,
                                buttonColor: AppColors.PRIMARY_COLOR,
                                textColor: AppColors.WHITE_COLOR,
                                onTap: () {
                                  if (controller.reasonType.value == '') {
                                    customSnackBar(
                                        title: 'cancel_reason_msg'.tr);
                                  } else {
                                    // controller.declineOrder(
                                    //   orderId: data.id.toString(),
                                    //   reason: controller.reasonType.value,
                                    // );
                                  }
                                });
                      }),
                    )
                  ],
                ),
              );
      }),
    );
  }
}
