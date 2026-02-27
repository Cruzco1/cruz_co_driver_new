import 'package:dropper/Utils/Loader/app_loader.dart';
import 'package:dropper/app_modules/bank_detail_view/controller/bank_controller.dart';
import 'package:get_storage/get_storage.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../model/bank_model.dart';

class BankDetailView extends StatefulWidget {
  BankDetailView({super.key});

  @override
  State<BankDetailView> createState() => _BankDetailViewState();
}

class _BankDetailViewState extends State<BankDetailView> with WidgetsBindingObserver {
  BankController controller = Get.put(BankController());
  final storage = GetStorage();
  RxBool showRefreshButton = false.obs;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    controller.getBackDetail();
    
    // Check if user came back from Stripe onboarding
    if (storage.read('stripe_onboarding_started') == true) {
      showRefreshButton.value = true;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // When app comes to foreground, check if onboarding was started
    if (state == AppLifecycleState.resumed) {
      final wasStripeStarted = storage.read('stripe_onboarding_started') == true;
      
      if (wasStripeStarted) {
        debugPrint('🔄 App resumed after Stripe onboarding - auto-refreshing bank details');
        
        // Automatically refresh bank details
        _refreshBankDetailsAfterStripe();
      }
    }
  }

  /// Automatically refresh bank details after Stripe onboarding
  Future<void> _refreshBankDetailsAfterStripe() async {
    try {
      // Wait a moment for deep link to be processed
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Refresh bank details
      await controller.getBackDetail(loading: false);
      
      // Clear the flag
      storage.write('stripe_onboarding_started', false);
      showRefreshButton.value = false;
      
      // Show success message if bank accounts are found
      if (controller.driverBanks.isNotEmpty) {
        Get.snackbar(
          'Success',
          'Bank account connected successfully!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppColors.PRIMARY_COLOR,
          colorText: AppColors.WHITE_COLOR,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      debugPrint('❌ Error refreshing bank details: $e');
      // Show refresh button as fallback
      showRefreshButton.value = true;
    }
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        PrimaryAppBar(
          appBarColor: AppColors.WHITE_COLOR,
          isDivider: true,
          prefixColor: AppColors.BLACK,
        ),
        Obx(
          () => controller.isGettingBank.isTrue
              ? SizedBox(
                  height: Get.height * 0.73,
                  child: customLoader(AppColors.PRIMARY_COLOR))
              : Expanded(
                  child: RefreshIndicator(
                  onRefresh: () => controller.getBackDetail(),
                  child: Column(
                    mainAxisAlignment: controller.driverBanks.isEmpty
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: [
                      controller.driverBanks.isEmpty
                          ? Center(
                              child: AppText(text: "Please Add Account"),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: controller.driverBanks.length,
                              itemBuilder: (context, index) {
                                final bank = controller.driverBanks[index];
                                
                                return Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  padding: EdgeInsets.all(16),
                                  width: Get.width,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Theme.of(context).cardColor,
                                    border: Border.all(
                                      color: bank.status == 'verified' 
                                        ? Colors.green.withOpacity(0.3)
                                        : Colors.orange.withOpacity(0.3),
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        spreadRadius: 2,
                                        blurRadius: 8,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Header Row with Bank Name and Status
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                AppText(
                                                  text: bank.bankName ?? 'Unknown Bank',
                                                  fontWeight: FontWeight.bold,
                                                  size: 18,
                                                  color: Theme.of(context).textTheme.titleLarge?.color,
                                                ),
                                                SizedBox(height: 4),
                                                // Status Badge
                                                Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: bank.getStatusColor().withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(12),
                                                    border: Border.all(
                                                      color: bank.getStatusColor(),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: AppText(
                                                    text: bank.getStatusText(),
                                                    size: 11,
                                                    fontWeight: FontWeight.w600,
                                                    color: bank.getStatusColor(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          // Delete Icon Button
                                          GestureDetector(
                                            onTap: () {
                                              _showDeleteConfirmationDialog(bank);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: Colors.red.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Icon(
                                                Icons.delete_outline,
                                                color: Colors.red,
                                                size: 24,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ), 
                                      
                                      Divider(height: 24, thickness: 1),
                                      
                                      // Bank Details
                                      _buildBankDetailRow(
                                        'Account Number',
                                        '••••••${bank.last4 ?? 'N/A'}',
                                        Icons.account_balance,
                                      ),
                                      SizedBox(height: 12),
                                      
                                      _buildBankDetailRow(
                                        'Routing Number',
                                        bank.routingNumber ?? 'N/A',
                                        Icons.route,
                                      ),
                                      SizedBox(height: 12),
                                      
                                      Row(
                                        children: [
                                          Expanded(
                                            child: _buildBankDetailRow(
                                              'Country',
                                              bank.country ?? 'N/A',
                                              Icons.flag,
                                            ),
                                          ),
                                          SizedBox(width: 16),
                                          Expanded(
                                            child: _buildBankDetailRow(
                                              'Currency',
                                              (bank.currency ?? 'usd').toUpperCase(),
                                              Icons.attach_money,
                                            ),
                                          ),
                                        ],
                                      ),
                                      
                                      // Default Badge (if applicable)
                                      if (bank.checkDefault()) ...[
                                        SizedBox(height: 12),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.check_circle,
                                                color: AppColors.PRIMARY_COLOR,
                                                size: 16,
                                              ),
                                              SizedBox(width: 6),
                                              AppText(
                                                text: 'Default Account',
                                                size: 12,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.PRIMARY_COLOR,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            )
                    ],
                  ),
                )),
        ),
        
        // Bottom Button Section - Only show when list is empty
        Obx(
          () => controller.driverBanks.isEmpty
              ? Padding(
                  padding: AppPaddings.horizontal,
                  child: Obx(
                    () => controller.isLoading.value
                        ? Center(child: CircularProgressIndicator())
                        : Obx(
                            () => showRefreshButton.value
                                ? AppButton(
                                    buttonWidth: Get.width,
                                    buttonName: "Refresh",
                                    buttonColor: AppColors.PRIMARY_COLOR,
                                    textColor: AppColors.WHITE_COLOR,
                                    onTap: () async {
                                      // Refresh bank details
                                      await controller.getBackDetail();
                                      // Reset flag after refresh
                                      storage.write('stripe_onboarding_started', false);
                                      showRefreshButton.value = false;
                                    },
                                  )
                                : AppButton(
                                    buttonWidth: Get.width,
                                    buttonName: "add_bank".tr,
                                    buttonColor: AppColors.PRIMARY_COLOR,
                                    textColor: AppColors.WHITE_COLOR,
                                    onTap: () async {
                                      // Set flag before redirecting
                                      storage.write('stripe_onboarding_started', true);
                                      showRefreshButton.value = true;
                                      
                                      // Create Stripe Connect Account and redirect to onboarding
                                      await controller.createStripeConnectAccount();
                                    },
                                  ),
                          ),
                  ),
                )
              : SizedBox.shrink(), // Empty widget when banks exist
        ),
        
        vSizedBox(height: 20),
      ],
    ),
  );
}

void _showDeleteConfirmationDialog(BankData bank) {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                color: Colors.red,
                size: 48,
              ),
            ),
            SizedBox(height: 20),
            
            // Title
            AppText(
              text: 'Delete Bank Account',
              fontWeight: FontWeight.bold,
              size: 20,
              color: Theme.of(context).textTheme.titleLarge?.color,
            ),
            SizedBox(height: 12),
            
            // Message
            AppText(
              text: 'Are you sure you want to delete ${bank.bankName ?? "this bank account"}?',
              size: 14,
              textAlign: TextAlign.center,
              color: AppColors.GRAY,
            ),
            SizedBox(height: 24),
            
            // Buttons
            Row(
              children: [
                // Cancel Button
                Expanded(
                  child: AppButton(
                    buttonName: 'Cancel',
                    buttonColor: Colors.grey.shade200,
                    textColor: AppColors.BLACK,
                    onTap: () {
                      Get.back(); // Close dialog
                    },
                  ),
                ),
                SizedBox(width: 12),
                
                // Delete Button
                Expanded(
                  child: AppButton(
                    buttonName: 'Delete',
                    buttonColor: Colors.red,
                    textColor: AppColors.WHITE_COLOR,
                    onTap: () async {
                      Get.back(); // Close dialog first
                      
                      // Show loading indicator
                      Get.dialog(
                        Center(child: CircularProgressIndicator()),
                        barrierDismissible: false,
                      );
                      
                      try {
                        await controller.deleteBank();
                        
                        // Close loading dialog
                        Get.back();
                        
                        // Force UI update
                        controller.driverBanks.refresh();
                      } catch (e) {
                        // Close loading dialog if still open
                        if (Get.isDialogOpen ?? false) {
                          Get.back();
                        }
                        debugPrint('❌ Error in delete: $e');
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    barrierDismissible: true,
  );
}

Widget _buildBankDetailRow(String label, String value, IconData icon) {
  return Row(
    children: [
      Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 18,
          color: AppColors.PRIMARY_COLOR,
        ),
      ),
      SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: label,
              size: 11,
              color: AppColors.GRAY,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 2),
            AppText(
              text: value,
              size: 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ],
        ),
      ),
    ],
  );
}
}