import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dropper/app_modules/earning/model/earning_model.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EarningDetailScreen extends StatelessWidget {
  final Transaction transaction;

  const EarningDetailScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    debugPrint('Transaction ID: ${transaction.id}');
    return Scaffold(
      body: CustomScrollView(
        slivers: [          // App Bar with Gradient Header
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            elevation: 8,
            shadowColor: AppColors.BLACK.withAlpha(80),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.PRIMARY_COLOR, 
                      AppColors.PRIMARY_COLOR.withOpacity(0.7),
                      AppColors.PRIMARY_COLOR.withOpacity(0.85)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.BLACK.withAlpha(40),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      text: transaction.formattedAmount,
                      size: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,                    ),
                    vSizedBox(height: 8.0),
                    AppText(
                      text: '${'order'.tr} #${transaction.orderId}',
                      size: 16,
                      color: Colors.white70,
                    ),
                  ],
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Get.back(),
            ),
            title: AppText(
              text: 'transaction_details'.tr,
              color: Colors.white,
              size: 20,
            ),
            backgroundColor: AppColors.PRIMARY_COLOR,
          ),
          // Main Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [                  // Transaction Summary Card
                  Card(
                    color: Theme.of(context).cardColor,
                    elevation: 4,
                    shadowColor: AppColors.BLACK.withAlpha(40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: AppColors.BLACK.withAlpha(10), width: 0.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailRow(
                            context,
                            'order_id'.tr,
                            transaction.orderId,
                            Icons.confirmation_number,
                            trailing: IconButton(
                              icon:  Icon(Icons.copy, size: 20, color: AppColors.PRIMARY_COLOR),
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: transaction.orderId));
                                Get.snackbar(
                                  'copied'.tr,
                                  'order_id_copied'.tr,
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: AppColors.PRIMARY_COLOR.withOpacity(0.7),
                                  colorText: Colors.white,
                                  duration: const Duration(seconds: 2),
                                );
                              },
                            ),
                          ),                          Divider(
                            height: 20,
                            thickness: 1,
                            color: AppColors.BLACK.withAlpha(50),
                          ),
                          _buildDetailRow(
                            context,
                            'customer_name'.tr,
                            transaction.customerName,
                            Icons.person,
                          ),
                          Divider(
                            height: 20,
                            thickness: 1,
                            color: AppColors.BLACK.withAlpha(50),
                          ),
                          _buildDetailRow(
                            context,
                            'amount'.tr,
                            transaction.formattedAmount,
                            Icons.attach_money,
                          ),
                          Divider(
                            height: 20,
                            thickness: 1,
                            color: AppColors.BLACK.withAlpha(50),
                          ),
                          _buildDetailRow(
                            context,
                            'date'.tr,
                            transaction.formattedDate,
                            Icons.calendar_today,
                          ),
                          Divider(
                            height: 20,
                            thickness: 1,
                            color: AppColors.BLACK.withAlpha(50),
                          ),
                          _buildDetailRow(
                            context,
                            'status'.tr,
                            transaction.status.capitalizeFirst!,
                            Icons.info,
                            valueColor: transaction.status == 'Completed'
                                ? Colors.green
                                : AppColors.PENDING_COLOR,
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: transaction.status == 'Completed'
                                    ? Colors.green.withOpacity(0.1)
                                    : AppColors.PENDING_COLOR.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: AppText(
                                text: transaction.status.capitalizeFirst!,
                                size: 12,
                                color: transaction.status == 'Completed'
                                    ? Colors.green
                                    : AppColors.PENDING_COLOR,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),                          Divider(
                            height: 20,
                            thickness: 1,
                            color: AppColors.BLACK.withAlpha(50),
                          ),                          _buildDetailRow(
                            context,
                            'payment_method'.tr,
                            'credit_card'.tr, // Use translation key instead of hardcoded string
                            Icons.credit_card,
                          ),
                          Divider(
                            height: 20,
                            thickness: 1,
                            color: AppColors.BLACK.withAlpha(50),
                          ),
                          _buildDetailRow(
                            context,
                            'notes'.tr,
                            'Delivered on time', // Simulated data
                            Icons.note,
                          ),
                        ],
                      ),
                    ),
                  ),
                  vSizedBox(height: 24.0),
                  // Map Preview (Optional)
                  AppText(
                    text: 'delivery_location'.tr,
                    size: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  vSizedBox(height: 16.0),                  Card(
                    elevation: 4,
                    shadowColor: AppColors.BLACK.withAlpha(40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: AppColors.BLACK.withAlpha(10), width: 0.5),
                    ),
                    child: SizedBox(
                      height: 200,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: GoogleMap(
                          // style: "assets/map_styles/uber.json",
                          initialCameraPosition: const CameraPosition(
                            target: LatLng(37.7749, -122.4194), // Sample location (San Francisco)
                            zoom: 14,
                          ),
                          markers: {
                            Marker(
                              markerId: const MarkerId('delivery_location'),
                              position: const LatLng(37.7749, -122.4194),
                              infoWindow: InfoWindow(title: 'delivery_location'.tr),
                            ),
                          },
                          liteModeEnabled: true, // Optimize for static preview
                        ),
                      ),
                    ),
                  ),
                  vSizedBox(height: 24.0),                  // Action Button
                  SizedBox(
                    width: Get.width,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.PRIMARY_COLOR,
                        foregroundColor: AppColors.WHITE_COLOR,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 4,
                        shadowColor: AppColors.BLACK.withAlpha(60),
                      ),
                      onPressed: () {
                        Get.snackbar(
                          'view_order'.tr,
                          'feature_coming_soon'.tr,
                          snackPosition: SnackPosition.BOTTOM,
                          // ignore: deprecated_member_use
                          backgroundColor: AppColors.PRIMARY_COLOR.withOpacity(0.7),
                          colorText: Colors.white,
                        );
                      },
                      child: AppText(
                        text: 'view_order_details'.tr,
                        size: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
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
  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    Color? valueColor,
    Widget? trailing,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: AppColors.BLACK.withAlpha(15),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: AppColors.PRIMARY_COLOR, size: 24),
          ),
          hSizedBox(width: 16.0),          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: label,
                    size: 14,
                    color: Theme.of(context).textTheme.bodySmall?.color,                  ),
                  vSizedBox(height: 6.0),
                  AppText(
                    text: value,
                    size: 16,
                    fontWeight: FontWeight.w600,
                    color: valueColor ?? Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ],
              ),
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
