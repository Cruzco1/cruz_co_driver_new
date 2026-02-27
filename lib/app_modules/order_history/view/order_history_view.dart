// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/utils/loader/app_loader.dart';
import 'package:get/get.dart';

import '../../../Utils/Loader/app_loader.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../OrderDetails/view/order_details.dart';
import '../../dashboard/controller/dashboard_controller.dart';
import '../../dashboard/view/order/widgets/order_widget.dart';

class OrderHistoryView extends StatefulWidget {
  const OrderHistoryView({Key? key}) : super(key: key);

  @override
  State<OrderHistoryView> createState() => _OrderHistoryViewState();
}

class _OrderHistoryViewState extends State<OrderHistoryView> {
  @override
  void initState() {
    // dashboardController.userOrderList();
    super.initState();
  }

  var dashboardController = Get.put(DashboardController());
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        return dashboardController.isLoading.isTrue
            ? customLoader(AppColors.PRIMARY_COLOR)
            : dashboardController.foodCompletedOrderList.isEmpty
                ? Padding(
                    padding: AppPaddings.defaultPadding,
                    child: SvgPicture.asset(
                      AppImages.emptyView,
                      height: Get.height / 1.5,
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    // shrinkWrap: true,
                    itemCount:
                        dashboardController.foodCompletedOrderList.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 16),
                        child: OrderWidget(
                          isFood: true,
                          isHistory: true,
                          foodOrderData:
                              dashboardController.foodCompletedOrderList[index],
                          onTap: () {
                            if (dashboardController
                                    .foodCompletedOrderList[index].status ==
                                'cancelled') {
                              appToastView(title: "orderCancelled".tr);
                            } else {
                              Get.to(OrderDetailsScreen(
                                data: dashboardController
                                    .foodCompletedOrderList[index],
                                isHistory: true,
                              ));
                            }
                          },
                        ),
                      );
                    },
                  );
      }),
    );
  }
}
