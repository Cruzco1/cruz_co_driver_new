// ignore_for_file: avoid_print, prefer_interpolation_to_compose_strings

import 'package:dropper/app_modules/earning/controller/earning_controller.dart';
import 'package:dropper/app_modules/payment_history/view/widget/my_point_card.dart' show backButton, backGroundImage, myPointsCard;
import 'package:dropper/utils/date_picker/custom_date_range_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/app_imports/app_imports.dart';

class EarningHistoryScreen extends StatelessWidget {
  EarningHistoryScreen({super.key});

  final controller = Get.put(EarningController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: backGroundImage(
        child:

        // Obx(() {
        //   return controller.isLoading.isTrue
        //       ? customLoading()
        //       :

          SafeArea(
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: Get.width * .05),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            backButton(),
                            controller.providerInvoices.isEmpty
                                ? const SizedBox.shrink()
                                : InkWell(
                                    onTap: () async {
                                      await launch(controller.pdfLink.value,
                                          forceSafariVC: false,
                                          forceWebView: false);

                                      // var iosPath =
                                      //     await getApplicationSupportDirectory();
                                      // var path = Platform.isAndroid
                                      //     ? '/storage/emulated/0/Download'
                                      //     : iosPath.absolute.path;
                                      // controller.download(
                                      //     controller.pdfLink.value,
                                      //     '$path${controller.fileName}');

                                      //'/storage/emulated/0/Android/data/com.takehair.partner${controller.fileName}');
                                    },
                                    child: CircleAvatar(
                                      radius: Get.height * .02,
                                      backgroundColor: AppColors.WHITE_COLOR,
                                      child: Icon(
                                        Icons.download_outlined,
                                        color: AppColors.BLACK,
                                      ),
                                    ),
                                  )
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: AppPaddings.horizontal,
                                child: AppText(
                                    text: 'earning_history'.tr,
                                    color: AppColors.WHITE_COLOR,
                                    fontWeight: FontWeight.w600,
                                    size: AppDimensions.FONT_SIZE_24),
                              ),
                              SizedBox(height: Get.height * 0.03),
                              Container(
                                width: Get.width,
                                height: Get.height * 0.75,
                                decoration: BoxDecoration(
                                    color: AppColors.WHITE_COLOR,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(22),
                                      topRight: Radius.circular(22),
                                    )),
                                child: Column(
                                  children: [
                                    SizedBox(height: Get.height * .02),
                                    Padding(
                                      padding: AppPaddings.horizontal,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                  top: Get.height * .01),
                                              child: DropdownButton<String>(
                                                alignment: AlignmentDirectional
                                                    .bottomCenter,
                                                borderRadius: AppBorderRadius
                                                    .BORDER_RADIUS_10,
                                                underline: Container(),
                                                isExpanded: true,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: AppColors.BLACK,
                                                    fontSize: AppDimensions
                                                        .FONT_SIZE_16),
                                                icon: const Icon(Icons
                                                    .keyboard_arrow_down_outlined),
                                                value: controller.seletedMode
                                                            .value ==
                                                        ''
                                                    ? 'Daily'
                                                    : controller
                                                        .seletedMode.value,
                                                items: <String>[
                                                  'Daily',
                                                  'Weekly',
                                                  'Monthly',
                                                  'Yearly'
                                                ].map((String value) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: value,
                                                    child: Text(value.tr),
                                                  );
                                                }).toList(),
                                                onChanged: (value) {
                                                  // if (value == 'Daily') {
                                                  //   controller
                                                  //       .updateMode('Daily');
                                                  // } else {
                                                  controller.updateMode(value!);
                                                  // }
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: Get.width * .15),
                                          Expanded(
                                            flex: 10,
                                            child: InkWell(
                                              onTap: () {
                                                // MaterialLocalizations
                                                //     localizations =
                                                //     MaterialLocalizations.of(
                                                //         context);

                                                showCustomDateRangePicker(
                                                  context,
                                                  dismissible: true,
                                                  minimumDate: DateTime.now()
                                                      .subtract(const Duration(
                                                          days: 360)),
                                                  maximumDate: DateTime.now(),
                                                  backgroundColor: Colors.white,
                                                  primaryColor:
                                                      AppColors.PRIMARY_COLOR,
                                                  onApplyClick: (start, end) {
                                                    print(
                                                        'start end $start $end');
                                                    controller
                                                        .updateStartEndDate(
                                                      end: DateFormat(
                                                              'yyyy-MM-dd')
                                                          .format(end),
                                                      start: DateFormat(
                                                              'yyyy-MM-dd')
                                                          .format(start),
                                                    );
                                                    controller.updateMode('');
                                                    // controller
                                                    //     .updateYearMonthWeek(
                                                    //         end: DateFormat(
                                                    //                 'yyyy-MM-dd')
                                                    //             .format(end),
                                                    //         start: DateFormat(
                                                    //                 'yyyy-MM-dd')
                                                    //             .format(start),
                                                    // year: '',
                                                    //   month: ''
                                                    // );
                                                  },
                                                  onCancelClick: () {
                                                    // Get.back();
                                                    controller
                                                        .updateYearMonthWeek(
                                                            end: '', start: '');
                                                    // setState(() {
                                                    //   endDate = null;
                                                    //   startDate = null;
                                                    // });
                                                  },
                                                );
                                              },
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        AppBorderRadius
                                                            .BORDER_RADIUS_10,
                                                    color:
                                                        AppColors.WHITE_COLOR,
                                                    border: Border.all(
                                                        color: AppColors.GRAY
                                                            .withOpacity(.2)),
                                                    // boxShadow: [BoxShadow(
                                                    //     color: AppColors.GRAY,
                                                    //     // blurRadius: 5,
                                                    //     // offset:const Offset(2,2),
                                                    //     // spreadRadius: 2
                                                    // )]
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(5),
                                                    child: Row(
                                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Icon(
                                                          Icons
                                                              .calendar_today_outlined,
                                                          size: Get.width * .04,
                                                        ),
                                                        SizedBox(
                                                            width: Get.width *
                                                                .02),
                                                        controller.startDate
                                                                        .value ==
                                                                    '' &&
                                                                controller
                                                                        .endDate
                                                                        .value ==
                                                                    ''
                                                            ? AppText(
                                                                text: DateFormat
                                                                        .yMMMMd(box.read(
                                                                                'langCode') ??
                                                                            'fr')
                                                                    .format(DateTime
                                                                        .now()),
                                                                maxLines: 2,
                                                                color:
                                                                    AppColors
                                                                        .BLACK,
                                                                size: AppDimensions
                                                                    .FONT_SIZE_15,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold)
                                                            : SizedBox(
                                                                width:
                                                                    Get.width *
                                                                        .23,
                                                                child: AppText(
                                                                    text: controller
                                                                            .startDate
                                                                            .value +
                                                                        ' / ' +
                                                                        controller
                                                                            .endDate
                                                                            .value,
                                                                    maxLines: 2,
                                                                    color: AppColors
                                                                        .BLACK,
                                                                    size: AppDimensions
                                                                        .FONT_SIZE_12,
                                                                    fontWeight:FontWeight.w700
                                                                        ),
                                                              ),
                                                      ],
                                                    ),
                                                  )),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: controller.providerInvoices.isEmpty
                                          ? Center(
                                              child: Image.asset(
                                                  AppImages.logoPng),
                                            )
                                          : ListView.builder(
                                              // padding: AppPaddings.horizontal,
                                              // controller:
                                              //     controller.scrollController,
                                              itemCount: controller
                                                  .providerInvoices.length,
                                              itemBuilder:
                                                  (BuildContext context,
                                                      index) {
                                                return myPointsCard(
                                                    context: context,
                                                    label: controller
                                                        .providerInvoices[index]
                                                        .cusName
                                                        .toString(),
                                                    value: double.parse(controller
                                                                .providerInvoices[
                                                                    index]
                                                                .providerEarning
                                                                .toString())
                                                            .toStringAsFixed(
                                                                2) +
                                                        ' ' +"£",
                                                        // ConstantsData
                                                        //     .currencySign,
                                                    date: localizeMonth(
                                                        controller
                                                            .providerInvoices[
                                                                index]
                                                            .orderDate),
                                                    // date: datewithSlashes(controller
                                                    //     .providerInvoices[index]
                                                    //     .orderDate),
                                                    onTap: () {
                                                      // Get.to(
                                                      //     ReservationSummeryScreen(
                                                      //   orderId: controller
                                                      //       .providerInvoices[
                                                      //           index]
                                                      //       .id
                                                      //       .toString(),
                                                      //   status: true,
                                                      // ));
                                                      // Get.toNamed('/orderSummery',
                                                      //     arguments: [
                                                      //       controller
                                                      //           .providerInvoices[
                                                      //               index]
                                                      //           .id
                                                      //           .toString(),
                                                      //       true
                                                      //     ]);
                                                    },
                                                    time: controller
                                                        .providerInvoices[index]
                                                        .orderTime,
                                                    trailing: CircleAvatar(
                                                      backgroundColor:
                                                          AppColors.BLACK,
                                                      radius: Get.height * .022,
                                                      child: Icon(
                                                        Icons
                                                            .arrow_forward_ios_sharp,
                                                        color: AppColors
                                                            .WHITE_COLOR,
                                                        size:
                                                            Get.height * 0.025,
                                                      ),
                                                    ));
                                              }),
                                    ),
                                    if (controller.isLoadMoreRunning.isTrue)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 10, bottom: 40),
                                        child: Center(
                                          child:customLoading( color:AppColors.PRIMARY_COLOR)
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
        // }),
      ),
    );
  }
}
