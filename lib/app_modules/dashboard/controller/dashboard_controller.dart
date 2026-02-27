// ==================== FIXED DASHBOARD CONTROLLER ====================
import 'package:dropper/app_modules/auth/model/logged_in_user_response_model.dart';
import 'package:dropper/app_modules/dashboard/view/order/model/user_order_model.dart';
import 'package:dropper/data/Repository/auth_repo.dart';
import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/data/data_sources/logged_in_user_data.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/app_modules/home/controller/home_controller.dart';
import 'package:dropper/app_modules/auth/model/auth_model.dart';

class DashboardController extends GetxController {
  final authController = Get.put(AuthController());

  @override
  void onInit() async {
    // Wait for initial setup to complete
    await Future.delayed(const Duration(milliseconds: 500));

    if (UserData.instance.userData != null) {
      _isOnline.value = UserData.instance.userData!.isOnline;
      update();
    }

    addStatus();
    authController.updateUserInfo();

    super.onInit();
  }

  void addStatus() {
    final status = storageBox.read(StorageConstants.onlineStatus);
    if (status != null) {
      if (status == false) {
        updateDriverStatus('offline');
        update();
      } else {
        updateDriverStatus('online');

        // ✅ FIX: Safe HomeController access with delay and checks
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (Get.isRegistered<HomeController>()) {
            try {
              final homeCtrl = Get.find<HomeController>();
              // ✅ Additional safety check for controller state
              if (!homeCtrl.isControllerDisposed &&
                  !homeCtrl.isNavigatingAway) {
                debugPrint(
                    '🔄 Dashboard: Triggering order fetch from HomeController');
                homeCtrl.getNewOrders();
              } else {
                debugPrint('⚠️ HomeController not ready for order fetch');
              }
            } catch (e) {
              debugPrint('❌ Error accessing HomeController: $e');
            }
          } else {
            debugPrint('⚠️ HomeController not registered yet');
          }
        });
        update();
      }
    } else {
      updateDriverStatus('offline');
      storageBox.write(StorageConstants.onlineStatus, false);
    }
  }

  final _isOnline = false.obs;

  set setOnline(value) => _isOnline.value = value;

  get getOnline => _isOnline.value;

  Future<bool> updateDriverStatus(String status) async {
    debugPrint(
        '=========================Update Driver Status =========================');
    isLoading(true);

    try {
      AuthModel? auth = AuthService.instance.authModel;

      if (auth!.data!.driver != null) {
        debugPrint('............auth model ${auth.data!.driver}');
      } else {
        debugPrint('.................${auth.data!.toJson()}');
      }

      var id = auth.data!.id.toString();

      Map<String, String> data = {
        'status': status,
      };

      var response = await AuthRepository().updateDriverStatus(data);

      if (response == null) {
        isLoading(false);
        debugPrint('❌ No response from server');
        return false;
      }

      var jsonData = jsonDecode(response.toString());
      debugPrint('response from controller $jsonData');

      if (jsonData['status_code'] == 200) {
        if (jsonData['data']["status"] == "online") {
          setOnline = true;
          storageBox.write(StorageConstants.onlineStatus, true);
          debugPrint('✅ Status changed to: ONLINE');

          // ✅ FIX: Trigger order fetch only when going online, not during init
          if (Get.isRegistered<HomeController>()) {
            Future.delayed(const Duration(milliseconds: 1000), () {
              try {
                final homeCtrl = Get.find<HomeController>();
                if (!homeCtrl.isControllerDisposed &&
                    !homeCtrl.isNavigatingAway) {
                  debugPrint('🔄 Going online - fetching orders');
                  homeCtrl.refreshData();
                }
              } catch (e) {
                debugPrint('❌ Error fetching orders after going online: $e');
              }
            });
          }
        } else {
          setOnline = false;
          storageBox.write(StorageConstants.onlineStatus, false);
          debugPrint('✅ Status changed to: OFFLINE');

          // ✅ FIX: Clear data when going offline
          if (Get.isRegistered<HomeController>()) {
            try {
              final homeCtrl = Get.find<HomeController>();
              if (!homeCtrl.isControllerDisposed) {
                debugPrint('🗑️ Going offline - clearing home data');
                homeCtrl.clearData();
              }
            } catch (e) {
              debugPrint('❌ Error clearing home data: $e');
            }
          }
        }
        return getOnline;
      } else {
        debugPrint('❌ Error: ${jsonData['message']}');
        customSnackBar(title: jsonData['message'].toString());
        return false;
      }
    } catch (e) {
      debugPrint('❌ Update Driver Status Error: $e');
      return false;
    } finally {
      isLoading(false);
    }
  }

  var isLoading = false.obs;
  var foodCompletedOrderList = <FoodOrder>[].obs;
  var foodOrderList = <FoodOrder>[].obs;
  var packagesOrderList = [].obs;

  @override
  void onClose() {
    debugPrint('🔴 DashboardController: Closing');
    super.onClose();
  }
}
