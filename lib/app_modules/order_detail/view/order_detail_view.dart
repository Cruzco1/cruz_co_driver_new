// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
//
// import '../../app_map/view/google_map_view.dart';
// import '../../dashboard/view/job_pool/model/driver_job_pool_model.dart';
// import '../widgets/order_detail_widget.dart';
//
// class OrderDetailView extends GetView<OrderDetailController> {
//   JobPoolData? orderDetail = Get.arguments;
//   OrderDetailView({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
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
//                         collapseMode: CollapseMode.parallax,
//                         background: AppGoogleMap(),
//                       ),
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
//                           return controller.isAccept.value == 0
//                               ? orderDetailMinWidget(
//                                   orderDetail: orderDetail,
//                                   acceptOnTap: () {
//                                     controller.updateOrderStatus(
//                                         context,
//                                         "accepted",
//                                         orderDetail!.id.toString(),
//                                         "delivery", paymentMode: orderDetail!.payment.paymentMode);
//                                     controller.updateOrderId(
//                                         orderDetail!.id.toString());
//                                     controller.updateAccept(1);
//                                   },
//                                   isDelivery: controller.isDelivery.value)
//                               : pickupDropOffOrderDetailWidget(
//                                   orderDetail: orderDetail,
//                                   isDelivery: controller.isDelivery.value,
//                                   onResArrived: () {
//                                     Future.delayed(
//                                         const Duration(microseconds: 500), () {
//                                       controller.updateOrderStatus(
//                                           context,
//                                           "picked_up",
//                                           orderDetail!.id.toString(),
//                                           "delivery");
//                                     });
//                                   },
//                                   arrived: () {
//                                     controller.updateOrderStatus(
//                                       context,
//                                       "dropped_off",
//                                       orderDetail!.id.toString(),
//                                       "delivery",
//                                       // orderDetail: orderDetail,
//                                     );
//                                   },
//                                   isDropOff: controller.isAccept.value == 2
//                                       ? true
//                                       : false);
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
//
//     // Scaffold(
//     //   body: Stack(
//     //     children: [
//     //       AppGoogleMap(),
//     //       Positioned(
//     //         top: 0,
//     //         left: 0,
//     //         right: 0,
//     //         child: PrimaryAppBar(
//     //           isImage: false,
//     //           title: 'New Order',
//     //           isPrefix: false,
//     //         ),
//     //       ),
//     //       Positioned.fill(child: Obx(() {
//     //         return SafeArea(
//     //           child: scrollableBottomSheet(
//     //               minHeight: 0.3,
//     //               initialHeight: 0.4,
//     //               maxHeight: controller.isAccept.value == 0
//     //                   ? controller.isDelivery.isTrue
//     //                       ? 0.67
//     //                       : 0.9
//     //                   : controller.isDelivery.isTrue
//     //                       ? 0.4
//     //                       : 0.63,
//     //               widget: Obx(() {
//     //                 return controller.isAccept.value == 0
//     //                     ? orderDetailMinWidget(
//     //                         orderDetail: orderDetail,
//     //                         acceptOnTap: () {
//     //                           controller.updateOrderStatus("accepted",
//     //                               orderDetail!.id.toString(), "delivery");
//     //                           controller
//     //                               .updateOrderId(orderDetail!.id.toString());
//     //                           controller.updateAccept(1);
//     //                         },
//     //                         isDelivery: controller.isDelivery.value)
//     //                     : pickupDropOffOrderDetailWidget(
//     //                         orderDetail: orderDetail,
//     //                         isDelivery: controller.isDelivery.value,
//     //                         onResArrived: () {
//     //                           Future.delayed(const Duration(microseconds: 500),
//     //                               () {
//     //                             controller.updateOrderStatus("picked_up",
//     //                                 orderDetail!.id.toString(), "delivery");
//     //                           });
//     //                         },
//     //                         arrived: () {
//     //                           controller.updateOrderStatus(
//     //                             "dropped_off",
//     //                             orderDetail!.id.toString(),
//     //                             "delivery",
//     //                             // orderDetail: orderDetail,
//     //                           );
//     //                         },
//     //                         isDropOff:
//     //                             controller.isAccept.value == 2 ? true : false);
//     //               })),
//     //         );
//     //       }))
//     //     ],
//     //   ),
//     // );
//   }
// }
