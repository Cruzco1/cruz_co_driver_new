// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
//
// import '../../../../app_map/view/google_map_view.dart';
// import '../model/user_order_model.dart';
// import '../widgets/order_flow_widget.dart';
//
// class OrderFlowView extends StatefulWidget {
//   const OrderFlowView({super.key});
//
//   @override
//   State<OrderFlowView> createState() => _OrderFlowViewState();
// }
//
// class _OrderFlowViewState extends State<OrderFlowView> {
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(OrderDetailController());
//     FoodOrder? packagesOrderData = Get.arguments;
//     return Scaffold(
//       body: SafeArea(
//         top: false,
//         child: Stack(
//           children: [
//             CustomScrollView(
//               slivers: [
//                 SliverAppBar(
//                   pinned: false,
//                   expandedHeight: Get.height / 1.5,
//                   automaticallyImplyLeading: false,
//                   flexibleSpace: Stack(
//                     children: [
//                       FlexibleSpaceBar(
//                           collapseMode: CollapseMode.parallax,
//                           background: AppGoogleMap()),
//                       Positioned(
//                         bottom: -10,
//                         left: 0,
//                         right: 0,
//                         child: Container(
//                           height: 20,
//                           decoration: const BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.vertical(
//                               top: Radius.circular(40),
//                             ),
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 SliverFillRemaining(
//                   hasScrollBody: false,
//                   child: Container(
//                     width: MediaQuery.of(context).size.width,
//                     decoration: BoxDecoration(
//                         color: AppColors.WHITE_COLOR,
//                         borderRadius: AppBorderRadius.BORDER_RADIUS_12),
//                     child: Padding(
//                         padding: AppPaddings.defaultPadding,
//                         child: Obx(() {
//                           return packagesOrderData!.status.toString() ==
//                                   'accepted'
//                               ? orderFlowMainWidget(
//                                   packagesOrderData: packagesOrderData,
//                                   // foodOrderData: foodOrderData,
//                                   acceptOnTap: () {
//                                     controller.updateOrderStatus(
//                                         context,
//                                         "accepted",
//                                         packagesOrderData.id.toString(),
//                                         "delivery",
//                                         paymentMode: packagesOrderData
//                                             .payment!.paymentMode);
//                                     controller.updateOrderId(
//                                         packagesOrderData.id.toString());
//                                     controller.updateAccept(1);
//                                   },
//                                 )
//                               : packagesOrderData.status.toString() ==
//                                           'picked_up' ||
//                                       packagesOrderData.status.toString() ==
//                                           'dropped_off'
//                                   ? pickupDropOffOrderDetailOrderFlowMainWidget(
//                                       packagesOrderData: packagesOrderData,
//                                       isDelivery: controller.isDelivery.value,
//                                       onResArrived: () {
//                                         Future.delayed(
//                                             const Duration(microseconds: 500),
//                                             () {
//                                           controller.updateOrderStatus(
//                                               context,
//                                               "picked_up",
//                                               packagesOrderData.id.toString(),
//                                               "food",
//                                               paymentMode: packagesOrderData
//                                                   .payment!.paymentMode);
//                                           setState(() {
//                                             packagesOrderData.status =
//                                                 'dropped_off';
//                                           });
//                                         });
//                                       },
//                                       arrived: () {
//                                         // Future.delayed(
//                                         //     const Duration(microseconds: 500),
//                                         //     () {
//                                         //   controller.updateOrderStatus(
//                                         //     context,
//                                         //     "dropped_off",
//                                         //     packagesOrderData.id.toString(),
//                                         //     "food",
//                                         //     paymentMode: packagesOrderData
//                                         //         .payment!.paymentMode,
//                                         //     foodOrderData: packagesOrderData,
//                                         //   );
//                                         //   controller.updateOrderId(
//                                         //       packagesOrderData.id.toString());
//                                         // });
//                                       },
//                                       isDropOff:
//                                           packagesOrderData.status.toString() ==
//                                                   'dropped_off'
//                                               ? true
//                                               : false)
//                                   : const SizedBox.shrink();
//                         })),
//                   ),
//                 ),
//               ],
//             ),
//             Positioned(
//               top: 0,
//               right: 0,
//               left: 0,
//               child: PrimaryAppBar(
//                 isImage: false,
//                 title: 'New Order',
//                 isPrefix: false,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
