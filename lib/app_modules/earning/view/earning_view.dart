import 'package:dropper/app_modules/earning/controller/earning_controller.dart';
import 'package:dropper/app_modules/ride_history/view/ride_history_view.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/loader/app_loader.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:sliver_tools/sliver_tools.dart';

class EarningView extends StatelessWidget {
  const EarningView({super.key});

  @override
  Widget build(BuildContext context) {
    final EarningController controller = Get.put(EarningController());

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Gradient Header
          SliverAppBar(
            leading: const SizedBox.shrink(),
            expandedHeight: Get.height * 0.43,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.PRIMARY_COLOR,
                      AppColors.PRIMARY_COLOR.withOpacity(0.6)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Obx(() {
                  // Check if data is available
                  if (controller.earningData.value == null) {
                    return Center(
                      child: customLoader(AppColors.WHITE_COLOR),
                    );
                  }

                  final data = controller.earningData.value!;

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      vSizedBox(height: Get.height * 0.06),
                      // Available Withdrawal Card
                      Container(
                        width: Get.width * 0.75,
                        height: Get.height * 0.2,
                        decoration: BoxDecoration(
                          color: AppColors.WHITE_COLOR.withAlpha(100),
                          borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.WHITE_COLOR.withAlpha(20),
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(
                              text: 'available_withdrawal'.tr,
                              size: AppDimensions.FONT_SIZE_18,
                              color: AppColors.WHITE_COLOR,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 8),
                            TweenAnimationBuilder<double>(
                              duration: const Duration(milliseconds: 1000),
                              tween: Tween(
                                begin: 0,
                                end: _safeParseDouble(data.availableWithdrawal),
                              ),
                              builder: (context, value, child) => AppText(
                                text: '\$${value.toStringAsFixed(2)}',
                                size: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () {
                                // Add withdraw functionality
                              },
                              child: AppButton(
                                buttonWidth: Get.width * 0.3,
                                buttonHeight: Get.height * 0.045,
                                textSize: AppDimensions.FONT_SIZE_12,
                                fontWeight: FontWeight.w700,
                                buttonRadius: AppBorderRadius.BORDER_RADIUS_100,
                                buttonName: "withdraw".tr,
                                buttonColor: AppColors.WHITE_COLOR,
                                textColor: AppColors.PRIMARY_COLOR,
                                onTap: () {
                                  _showWithdrawDialog(context, controller);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      vSizedBox(),
                      // Stats Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildEarningsStat(
                            context,
                            "this_week".tr,
                            data.thisWeekEarning,
                            AppImages.calender,
                          ),
                          _buildEarningsStat(
                            context,
                            'orders'.tr,
                            data.thisWeekOrder,
                            AppImages.deliverySvg,
                          ),
                          _buildEarningsStat(
                            context,
                            'tips'.tr,
                            data.thisWeekTipAmount,
                            AppImages.earningSvg,
                          ),
                        ],
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
          // Main Content
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: Obx(() {
              if (controller.isLoading.value) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: customLoader(AppColors.PRIMARY_COLOR),
                  ),
                );
              }

              if (controller.earningData.value == null) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: AppText(text: 'No earnings data available'),
                  ),
                );
              }

              return MultiSliver(
                children: [
                  // Earnings Chart
                  SliverToBoxAdapter(
                    child: _buildEarningsChart(controller),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  // Transaction History Header
                  SliverPinnedHeader(
                    child: Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: 'transaction_history'.tr,
                            size: 20,
                            fontWeight: FontWeight.w600,
                          ),
                          Row(
                            children: [
                              // TextButton(
                              //   onPressed: () {
                              //     Get.to(() => RideHistoryView());
                              //   },
                              //   child: AppText(
                              //     text: 'rides'.tr,
                              //     color: AppColors.PRIMARY_COLOR,
                              //   ),
                              // ),
                              // TextButton(
                              //   onPressed: () {
                              //     _showFilterDialog(context, controller);
                              //   },
                              //   child: AppText(
                              //     text: 'filter'.tr,
                              //     color: AppColors.PRIMARY_COLOR,
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Transaction List
                  _buildTransactionList(controller, context),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

// Yeh method apni EarningView class mein add karein
  void _showWithdrawDialog(BuildContext context, EarningController controller) {
    final TextEditingController amountController = TextEditingController();
    final RxBool isAmountValid = false.obs;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: AppText(
          text: 'Withdraw Amount'.tr,
          size: 20,
          fontWeight: FontWeight.w600,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Available Balance Display
            // Container(
            //   padding: const EdgeInsets.all(12),
            //   decoration: BoxDecoration(
            //     color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
            //     borderRadius: BorderRadius.circular(8),
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       AppText(
            //         text: 'available_balance'.tr,
            //         size: 14,
            //         fontWeight: FontWeight.w500,
            //       ),
            //       AppText(
            //         text:
            //             '\$${controller.earningData.value?.availableWithdrawal ?? "0.00"}',
            //         size: 16,
            //         fontWeight: FontWeight.bold,
            //         color: AppColors.PRIMARY_COLOR,
            //       ),
            //     ],
            //   ),
            // ),
            const SizedBox(height: 16),

            // Amount Input Field
            AppText(
              text: 'Enter Amount'.tr,
              size: 14,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '0.00',
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AppText(
                    text: '\$',
                    size: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      BorderSide(color: AppColors.PRIMARY_COLOR, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              onChanged: (value) {
                final amount = double.tryParse(value) ?? 0;
                final available = _safeParseDouble(
                    controller.earningData.value?.availableWithdrawal ?? "0");
                isAmountValid.value = amount > 0 && amount <= available;
              },
            ),
            const SizedBox(height: 8),

            // Validation Message
            amountController.text.isNotEmpty && !isAmountValid.value
                ? AppText(
                    text: 'invalid_amount'.tr,
                    size: 12,
                    color: Colors.red,
                  )
                : const SizedBox.shrink(),
          ],
        ),
        actions: [
          // Cancel Button
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: AppText(
              text: 'cancel'.tr,
              color: Colors.grey,
            ),
          ),

          // Continue Button
          Obx(() => ElevatedButton(
                onPressed: isAmountValid.value
                    ? () async {
                        final amount = amountController.text.trim();
                        Get.back(); // Dialog close karein

                        // Pehle driver account check karein
                        //  await controller.checkDriveerAccount();

                        // Phir withdraw function call karein
                        await controller.withDrawAmount(amount);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.PRIMARY_COLOR,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: AppText(
                  text: 'continue'.tr,
                  color: isAmountValid.value
                      ? AppColors.WHITE_COLOR
                      : Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                ),
              )),
        ],
      ),
    );
  }

// Aur yeh bhi add karein - Quick Withdraw Buttons (Optional)
  Widget _buildQuickAmountButtons(
    TextEditingController controller,
    RxBool isAmountValid,
    double availableAmount,
  ) {
    final quickAmounts = [50.0, 100.0, 200.0];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: 'quick_select'.tr,
          size: 12,
          color: Colors.grey,
        ),
        const SizedBox(height: 8),
        Row(
          children: quickAmounts.map((amount) {
            if (amount <= availableAmount) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () {
                    controller.text = amount.toStringAsFixed(2);
                    isAmountValid.value = true;
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.PRIMARY_COLOR),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: AppText(
                      text: '\$$amount',
                      size: 14,
                      color: AppColors.PRIMARY_COLOR,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEarningsChart(EarningController controller) {
    if (controller.earningsTrend.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: 'earnings_trend'.tr,
            size: 20,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Center(
            child: AppText(text: 'No earnings trend data available'),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: 'earnings_trend'.tr,
          size: 20,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 300,
          child: BarChart(
            BarChartData(
              barGroups: List.generate(
                controller.earningsTrend.length,
                (index) {
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: controller.earningsTrend[index].amount,
                        color: AppColors.PRIMARY_COLOR,
                        width: 16,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                    barsSpace: 10,
                  );
                },
              ),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 40,
                    getTitlesWidget: (value, _) => Text('\$${value.toInt()}'),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, _) {
                      if (value >= 0 &&
                          value < controller.earningsTrend.length) {
                        final date =
                            controller.earningsTrend[value.toInt()].date;
                        try {
                          final parsedDate = DateTime.parse(date);
                          return Text(DateFormat('E').format(parsedDate));
                        } catch (e) {
                          return Text(date.substring(0, 3));
                        }
                      }
                      return const Text('');
                    },
                  ),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              gridData: FlGridData(show: true),
              borderData: FlBorderData(show: false),
              groupsSpace: 20,
              maxY: controller.earningsTrend
                      .map((e) => e.amount)
                      .reduce((a, b) => a > b ? a : b) *
                  1.2,
              barTouchData: BarTouchData(
                enabled: true,
                touchTooltipData: BarTouchTooltipData(
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    final trend = controller.earningsTrend[group.x];
                    return BarTooltipItem(
                      '${trend.date}\n💰 \$${trend.amount.toStringAsFixed(2)}',
                      const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionList(
      EarningController controller, BuildContext context) {
    if (controller.filteredTransactions.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: AppText(text: 'No transactions found'),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final transaction = controller.filteredTransactions[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ListTile(
                onTap: () {
                  controller.navigateToDetail(transaction);
                },
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.receipt_long,
                    color: AppColors.PRIMARY_COLOR,
                  ),
                ),
                title: AppText(
                  text: '${'order'.tr} #${transaction.id}',
                  size: 16,
                  fontWeight: FontWeight.w500,
                ),
                subtitle: AppText(
                  text: _formatDate(transaction.createdAt.toString()),
                  size: 14,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
                trailing: AppText(
                  text: '\$${transaction.payment?.driverAmount.toString()}',
                  size: 16,
                  color: AppColors.PRIMARY_COLOR,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
        childCount: controller.filteredTransactions.length,
      ),
    );
  }

  Widget _buildEarningsStat(
    BuildContext context,
    String label,
    String value,
    String icon,
  ) {
    final cleanValue = _safeParseDouble(value);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.WHITE_COLOR.withAlpha(100),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SvgPicture.asset(
            icon,
            colorFilter: ColorFilter.mode(
              AppColors.WHITE_COLOR,
              BlendMode.srcIn,
            ),
            width: 24,
            height: 24,
          ),
        ),
        const SizedBox(height: 8),
        AppText(
          text: label,
          color: AppColors.WHITE_COLOR,
          fontWeight: FontWeight.w600,
        ),
        TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 800),
          tween: Tween(begin: 0, end: cleanValue),
          builder: (context, val, child) => AppText(
            text: '\$${val.toStringAsFixed(2)}',
            size: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.WHITE_COLOR,
          ),
        ),
      ],
    );
  }

  double _safeParseDouble(String value) {
    try {
      return double.parse(value.replaceAll('\$', '').trim());
    } catch (e) {
      return 0.0;
    }
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('yMMMd').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  void _showFilterDialog(BuildContext context, EarningController controller) {
    final RxString tempTimeRange = controller.selectedTimeRange.value.obs;
    final RxString tempStatus = controller.selectedStatus.value.obs;
    final Rx<DateTime?> tempStartDate =
        (controller.customStartDate.value ?? DateTime.now()).obs;
    final Rx<DateTime?> tempEndDate =
        (controller.customEndDate.value ?? DateTime.now()).obs;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: AppText(text: 'filter_transactions'.tr),
        content: SingleChildScrollView(
          child: Obx(() => Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'time_range'.tr,
                    size: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  RadioListTile<String>(
                    title: AppText(text: 'all'.tr),
                    value: 'all',
                    groupValue: tempTimeRange.value,
                    onChanged: (value) => tempTimeRange.value = value!,
                  ),
                  RadioListTile<String>(
                    title: AppText(text: 'today'.tr),
                    value: 'today',
                    groupValue: tempTimeRange.value,
                    onChanged: (value) => tempTimeRange.value = value!,
                  ),
                  RadioListTile<String>(
                    title: AppText(text: 'this_week'.tr),
                    value: 'week',
                    groupValue: tempTimeRange.value,
                    onChanged: (value) => tempTimeRange.value = value!,
                  ),
                  RadioListTile<String>(
                    title: AppText(text: 'this_month'.tr),
                    value: 'month',
                    groupValue: tempTimeRange.value,
                    onChanged: (value) => tempTimeRange.value = value!,
                  ),
                  RadioListTile<String>(
                    title: AppText(text: 'custom_range'.tr),
                    value: 'custom',
                    groupValue: tempTimeRange.value,
                    onChanged: (value) => tempTimeRange.value = value!,
                  ),
                  if (tempTimeRange.value == 'custom') ...[
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () async {
                        final range = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                          builder: (context, child) => Theme(
                            data: Theme.of(context).copyWith(
                              colorScheme: ColorScheme.light(
                                primary: AppColors.PRIMARY_COLOR,
                              ),
                            ),
                            child: child!,
                          ),
                        );
                        if (range != null) {
                          tempStartDate.value = range.start;
                          tempEndDate.value = range.end;
                        }
                      },
                      child: AppText(
                        text: tempStartDate.value == null
                            ? 'select_date_range'.tr
                            : '${DateFormat('MMM dd, yyyy').format(tempStartDate.value!)} - ${DateFormat('MMM dd, yyyy').format(tempEndDate.value!)}',
                        color: AppColors.PRIMARY_COLOR,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  AppText(
                    text: 'status'.tr,
                    size: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  DropdownButton<String>(
                    value: tempStatus.value,
                    isExpanded: true,
                    items: [
                      DropdownMenuItem(
                        value: 'all',
                        child: AppText(text: 'all'.tr),
                      ),
                      DropdownMenuItem(
                        value: 'Completed',
                        child: AppText(text: 'completed'.tr),
                      ),
                      DropdownMenuItem(
                        value: 'Pending',
                        child: AppText(text: 'pending'.tr),
                      ),
                    ],
                    onChanged: (value) => tempStatus.value = value!,
                  ),
                ],
              )),
        ),
        actions: [
          // TextButton(
          //   onPressed: () {
          //     controller.resetFilters();
          //     Get.back();
          //     Get.snackbar('filter_reset'.tr, 'filters_cleared'.tr);
          //   },
          //   child: AppText(text: 'reset'.tr, color: Colors.red),
          // ),
          // TextButton(
          //   onPressed: () {
          //     controller.selectedTimeRange.value = tempTimeRange.value;
          //     controller.selectedStatus.value = tempStatus.value;
          //     controller.customStartDate.value = tempStartDate.value;
          //     controller.customEndDate.value = tempEndDate.value;
          //    // controller.applyFilters();
          //     Get.back();
          //     Get.snackbar('filter_applied'.tr, 'filters_applied'.tr);
          //   },
          //   child: AppText(text: 'apply'.tr, color: AppColors.PRIMARY_COLOR),
          // ),
        ],
      ),
    );
  }
}
