// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/auth/controller/auth_controller.dart';
// import 'package:dropper/app_modules/dashboard/controller/dashboard_controller.dart';
import 'package:get/get.dart';

import '../../../../../Utils/Loader/app_loader.dart';
import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../auth/controller/auth_controller.dart';
import '../../../../order_detail/controller/order_detail_controller.dart';
import '../../../controller/dashboard_controller.dart';
import '../model/user_order_model.dart';
import '../widgets/order_widget.dart';

class OrdersView extends StatefulWidget {
  OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  final controller = Get.put(AuthController());
  final orderDetailController = Get.put(OrderDetailController());

  final orderListController = Get.put(DashboardController());

  FoodOrder? packagesOrderData;
  FoodOrder? foodOrderData;

  @override
  initState() {
    super.initState();
    // orderListController.userOrderList();
  }

  Widget build(BuildContext context) {
    return Obx(() {
      if (orderListController.isLoading.isTrue &&
          orderListController.foodOrderList.isEmpty) {
        // Show full screen loader only on initial load
        return Center(child: customLoader(AppColors.PRIMARY_COLOR));
      }

      return Expanded(
        child:
        // RefreshIndicator(
          // onRefresh: () => orderListController.userOrderList(loading: false),
          // child:
          ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: orderListController.foodOrderList.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () async {
                  orderDetailController.updateDeliveryStatus(false);

                  if (orderListController.foodOrderList[index].status ==
                      'cancelled') {
                    appToastView(title: "orderCancelled".tr);
                  } else {
                    await Get.toNamed(
                      Routes.foodOrderFlow,
                      arguments: orderListController.foodOrderList[index].id
                          .toString(),
                    );
                    // await orderListController.userOrderList(loading: false);
                  }
                },
                child: OrderWidget(
                  isFood: true,
                  foodOrderData: orderListController.foodOrderList[index],
                ),
              );
            },
          ),
        // ),
      );
    });
  }
}
