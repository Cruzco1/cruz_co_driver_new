import 'package:get/get.dart';

import '../../../Utils/app_imports/app_imports.dart';
import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../data/data_sources/remote/api_manager.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../model/driver_payments_model.dart';

class DriverPaymentsController extends GetxController {
  var isLoading = false.obs;

  var orderDetail = [];
  var todaySum = 0.0.obs;

  // getDriverPayments() async {
  //   debugPrint(
  //       '=========================Driver Payments=========================');
  //   isLoading(true);
  //   var response = await ApiManager().requestAPi(ApiConstant.driver_payouts,
  //       data: {"driver_id": UserData.instance.userData!.driver.id});
  //   var jsonData = jsonDecode(response.toString());
  //   if (response != null) {
  //     if (jsonData['status'] == 200) {
  //       var data = driverPaymentsFromJson(response);
  //       orderDetail = data.foodOrders;
  //       todaySum.value = data.sum;
  //       isLoading(false);
  //       update();
  //     } else {
  //       appToastView(title: jsonData['message'].toString());
  //     }
  //   } else {}
  //   isLoading(false);
  // }
}
