//
//
// import 'package:dropper/app_modules/home/model/order_model.dart';
// import 'package:dropper/app_modules/order_details/view/order_details_view.dart';
//
//
// import 'package:dropper/utils/app_imports/app_imports.dart';
// import 'package:dropper/utils/loader/app_loader.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../dashboard/controller/dashboard_controller.dart';
//
// import '../controller/home_controller.dart';
//
// class HomeView extends StatefulWidget {
//   const HomeView({super.key});
//
//   @override
//   State<HomeView> createState() => _HomeViewState();
// }
//
// class _HomeViewState extends State<HomeView> with SingleTickerProviderStateMixin {
//   late DashboardController dashboardController;
//   late HomeController homeController;
//   late AnimationController _animationController;
//   late Animation<double> _animation;
//
//   @override
//   void initState() {
//     super.initState();
//     dashboardController = Get.put(DashboardController());
//     homeController = Get.put(HomeController());
//
//     // Setup animation for the slider
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//
//     _animation = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeInOut)
//     );
//
//     // Set initial animation state based on online status
//     if (dashboardController.isOnline.value) {
//       _animationController.value = 1.0;
//     } else {
//       _animationController.value = 0.0;
//     }
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   void _navigateToOrderDetails(Order order) {
//     Get.to(() => OrderDetailsScreen(order: order), transition: Transition.rightToLeft);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Online/Offline Slider
//         _buildOnlineOfflineSlider(),
//
//         // Orders List
//         Expanded(
//           child: Obx(() {
//             if (homeController.isLoading.value) {
//               return Center(child: customLoader(AppColors.PRIMARY_COLOR));
//             } else if (homeController.orderList.isEmpty) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.inbox_outlined,
//                       size: 80,
//                       color: Theme.of(context).primaryColor.withOpacity(0.5),
//                     ),
//                     const SizedBox(height: 16),                    AppText(
//                       text: 'no_orders_available'.tr,
//                       size: 18,
//                       fontWeight: FontWeight.w500,
//                       color: Theme.of(context).textTheme.bodyLarge?.color,
//                     ),
//                     const SizedBox(height: 8),
//                     Obx(() => AppText(
//                       text: dashboardController.isOnline.value
//                           ? 'waiting_for_orders'.tr
//                           : 'go_online_to_receive_orders'.tr,
//                       size: 14,
//                       color: Theme.of(context).textTheme.bodyMedium?.color,
//                     )),
//                   ],
//                 ),
//               );
//             } else {              return ListView.builder(
//                 padding: const EdgeInsets.only(top: 8),
//                 shrinkWrap: true,
//                 physics: const BouncingScrollPhysics(),
//                 itemCount: homeController.orderList.length,
//                 itemBuilder: (context, index) {
//                   final order = homeController.orderList[index];                  return Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 10, vertical: 10),
//                     child: GestureDetector(
//                       onTap: () => _navigateToOrderDetails(order),
//                       child: Card(
//                         elevation: 2,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: AppBorderRadius.BORDER_RADIUS_10),
//                         child: ListTile(
//                           contentPadding:
//                               EdgeInsets.all(AppDimensions.FONT_SIZE_16),
//                           title: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               AppText(
//                                 text: order.totalAmount,
//                                 style: TextStyle(
//                                   fontSize: AppDimensions.FONT_SIZE_20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Image.asset(
//                                 AppImages.logoPng,
//                                 width: 25,
//                                 height: 25,
//                               ),
//                             ],
//                           ),
//                           subtitle: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const SizedBox(height: 8),
//                               AppText(
//                                 text: order.storeName,
//                                 style: const TextStyle(
//                                   fontSize: AppDimensions.FONT_SIZE_16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Row(
//                                 children: [
//                                   const Icon(Icons.location_on,
//                                       size: 16, color: Colors.grey),
//                                   const SizedBox(width: 4),
//                                   AppText(
//                                     text: 'Est. ${order.distance} mi',
//                                     style: const TextStyle(
//                                       fontSize: AppDimensions.FONT_SIZE_14,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 16),
//                                   const Icon(Icons.shopping_cart,
//                                       size: 16, color: Colors.grey),
//                                   const SizedBox(width: 4),
//                                   AppText(
//                                     text:
//                                         '${order.itemCount} items (${order.unitCount} units)',
//                                     style: const TextStyle(
//                                       fontSize: AppDimensions.FONT_SIZE_14,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               AppText(
//                                 text: order.address,
//                                 style: const TextStyle(
//                                   fontSize: AppDimensions.FONT_SIZE_14,
//                                 ),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                               if (order.estimatedTime != null)
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 4),
//                                   child: Row(
//                                     children: [
//                                       const Icon(Icons.access_time, size: 16, color: Colors.grey),
//                                       const SizedBox(width: 4),
//                                       AppText(
//                                         text: order.estimatedTime!,
//                                         style: const TextStyle(
//                                           fontSize: AppDimensions.FONT_SIZE_14,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             }
//           }),
//         ),
//       ],
//     );
//   }
//
//   // Custom slider for online/offline status
//   Widget _buildOnlineOfflineSlider() {
//     return Obx(() {      // Set animation value based on online status
//       if (dashboardController.isOnline.value) {
//         _animationController.forward();
//       } else {
//         _animationController.reverse();
//       }
//
//       return Center(
//         child: Container(
//           margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//           width: 200, // Fixed smaller width
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Colors.grey[300]!,
//                 Colors.grey[300]!,
//                 Theme.of(context).primaryColor,
//                 Theme.of(context).primaryColor,
//               ],
//               stops: const [0.0, 0.5, 0.5, 1.0],
//               begin: Alignment.centerLeft,
//               end: Alignment.centerRight,
//             ),
//             borderRadius: BorderRadius.circular(50),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 blurRadius: 4,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: GestureDetector(
//             onHorizontalDragUpdate: (details) {
//               // Calculate new position
//               double delta = details.primaryDelta! / 200; // Adjust sensitivity
//               double newValue = _animationController.value + delta;
//               _animationController.value = newValue.clamp(0.0, 1.0);
//             },
//             onHorizontalDragEnd: (details) async {
//               // Snap to nearest position and update online status
//               if (_animationController.value > 0.5) {
//                 _animationController.forward();
//                 if (!dashboardController.isOnline.value) {
//                   if (await HelperFunctions().checkLocationPermissions()) {
//                     //dashboardController.updateOnlineStatus(true, context);
//                   } else {
//                     _animationController.reverse();
//                   }
//                 }
//               } else {
//                 _animationController.reverse();
//                 if (dashboardController.isOnline.value) {
//                   //dashboardController.updateOnlineStatus(false, context);
//                 }
//               }
//             },
//             onTap: () async {
//               if (dashboardController.isOnline.value) {
//               //  dashboardController.updateOnlineStatus(false, context);
//                 _animationController.reverse();
//               } else {
//                 if (await HelperFunctions().checkLocationPermissions()) {
//                  // dashboardController.updateOnlineStatus(true, context);
//                   _animationController.forward();
//                 }
//               }
//             },
//             child: AnimatedBuilder(
//               animation: _animation,
//               builder: (context, child) {
//                 return Container(
//                   width: 190, // Adjusted inner container width
//                   height: 50,
//                   padding: const EdgeInsets.all(5),
//                   child: Stack(
//                     children: [
//                       // Slider background with text
//                       Positioned.fill(
//                         left: 0.0,
//                         right: 0.0,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center, // Center the text
//                           children: [
//                             Expanded(
//                               child: Center(                                child: Text(
//                                   'offline'.tr,
//                                   textAlign: TextAlign.center, // Center text
//                                   style: TextStyle(
//                                     color: _animation.value < 0.5
//                                         ? Colors.black87
//                                         : Colors.grey[400],
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                               child: Center(                                child: Text(
//                                   'online'.tr,
//                                   textAlign: TextAlign.center, // Center text
//                                   style: TextStyle(
//                                     color: _animation.value > 0.5
//                                         ? Colors.white
//                                         : Colors.grey[400],
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       // Slider thumb
//                       Positioned(
//                         left: 5 + (_animation.value * 140), // Simple formula for the smaller container
//                         child: Container(
//                           width: 40,
//                           height: 40,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.2),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Center(
//                             child: Icon(
//                               _animation.value > 0.5
//                                 ? Icons.check_circle_rounded
//                                 : Icons.offline_bolt_rounded,
//                               color: _animation.value > 0.5
//                                 ? Theme.of(context).primaryColor
//                                 : Colors.grey[600],
//                               size: 24,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       );
//     });
//   }
//     // This method has been replaced with _navigateToOrderDetails
//   // The bottom sheet implementation is now moved to a separate screen
// }
