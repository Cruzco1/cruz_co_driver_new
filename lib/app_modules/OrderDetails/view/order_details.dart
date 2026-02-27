// ignore_for_file: must_be_immutable

// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
import 'package:dropper/app_modules/home/model/order_model.dart';
import 'package:get/get.dart';

import '../../../utils/app_imports/app_imports.dart';
import '../../app_map/controller/google_map_controller.dart';
import '../../app_map/view/google_map_view.dart';
import '../../dashboard/view/order/model/user_order_model.dart';
import '../../dashboard/view/order/widgets/food_order_flow_widgets.dart';
import '../../order_detail/controller/order_detail_controller.dart';

class OrderDetailsScreen extends StatefulWidget {
  FoodOrder data;
  bool isHistory;
  OrderDetailsScreen({Key? key, required this.data, this.isHistory = false})
      : super(key: key);

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  final controller = Get.put(OrderDetailController());
  var mapController = Get.put(MapController());
  // @override
  // void initState() {
  //   super.initState();
  // }
  bool isPolylinesCreated = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Move map initialization logic here
    if (!isPolylinesCreated) {
      mapController
          .drawPolyLine(
        context,
        originLong: double.parse(widget.data.restaurant!.longitude!),
        originLat: double.parse(widget.data.restaurant!.latitude!),
        destinationlang: double.parse(widget.data.dLng!),
        destinationLat: double.parse(widget.data.dLat!),
      )
          .then((value) {
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Stack(children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: false,
                expandedHeight: Get.height / 1.5,
                automaticallyImplyLeading: false,
                flexibleSpace: Stack(
                  children: [
                    FlexibleSpaceBar(
                        collapseMode: CollapseMode.parallax,
                        background: Padding(
                          padding: EdgeInsets.only(top: Get.height * .13),
                          child: AppGoogleMap(
                            isPolyLine: true,
                            isMarkers: true,
                          ),
                        )),
                    Positioned(
                      bottom: -10,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(40),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: AppColors.WHITE_COLOR,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_12),
                  child: Padding(
                      padding: AppPaddings.defaultPadding,
                      child: foodDetailsWidget(
                        foodOrderData: widget.data,
                      )),
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: PrimaryAppBar(
              isImage: false,
              title: widget.isHistory ? 'order_history'.tr : 'new_order'.tr,
              isPrefix: true,
            ),
          ),
        ]),
      ),
    );
  }
}
