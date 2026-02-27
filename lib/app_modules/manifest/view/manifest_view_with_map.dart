// import 'package:dropper/app_modules/manifest/controller/manifest_controller.dart';
// import 'package:dropper/app_modules/manifest/controller/manifest_map_controller.dart';
// import 'package:dropper/app_modules/manifest/model/manifest_model.dart';
// import 'package:dropper/utils/app_imports/app_imports.dart';
// import 'package:dropper/utils/loader/app_loader.dart';
// import 'package:dropper/utils/widgets/custom_google_map.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:intl/intl.dart';
//
// class ManifestViewWithMap extends StatefulWidget {
//   const ManifestViewWithMap({Key? key}) : super(key: key);
//
//   @override
//   State<ManifestViewWithMap> createState() => _ManifestViewWithMapState();
// }
//
// class _ManifestViewWithMapState extends State<ManifestViewWithMap> {
//   final ManifestController manifestController = Get.put(ManifestController());
//   final ManifestMapController mapController = Get.put(ManifestMapController());
//   final DraggableScrollableController _sheetController =
//       DraggableScrollableController();
//
//   Rx<ManifestItem?> selectedItem = Rx<ManifestItem?>(null);
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize markers and routes for all manifest items
//     ever(manifestController.manifestItems, (_) {
//       // First create markers
//       mapController
//           .createMarkersFromManifestItems(manifestController.manifestItems);
//
//       // Then generate routes for all items
//       mapController.getCurrentLocationOnce().then((_) {
//         if (manifestController.manifestItems.isNotEmpty) {
//           mapController.generateRoutesForAllManifestItems(
//               manifestController.manifestItems);
//         }
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: AppColors.PRIMARY_COLOR.withOpacity(0.8),
//         title: Obx(() => Text(
//               manifestController.selectedDate.value.day == DateTime.now().day
//                   ? 'today_s_manifest'.tr
//                   : 'manifest'.tr,
//               style: const TextStyle(color: Colors.white),
//             )),
//         elevation: 0,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           // Full screen map
//           SizedBox(
//             height: MediaQuery.of(context).size.height,
//             width: MediaQuery.of(context).size.width,
//             child: _buildMap(),
//           ),
//
//           // Draggable sheet for manifest items
//           DraggableScrollableSheet(
//             initialChildSize: 0.4, // Initial height (40% of screen)
//             minChildSize: 0.2, // Min height when collapsed (20% of screen)
//             maxChildSize: 0.8, // Max height when expanded (80% of screen)
//             controller: _sheetController,
//             builder: (context, scrollController) {
//               return Container(
//                 decoration: BoxDecoration(
//                   color: Theme.of(context).scaffoldBackgroundColor,
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(20),
//                     topRight: Radius.circular(20),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: const Offset(0, -3),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     // Handle
//                     Container(
//                       margin: const EdgeInsets.only(top: 8, bottom: 16),
//                       width: 40,
//                       height: 5,
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         borderRadius: BorderRadius.circular(5),
//                       ),
//                     ),
//
//                     // Date picker
//                     _buildDateHeader(context, manifestController),
//
//                     // Stats summary
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 16.0, vertical: 8.0),
//                       child: _buildSummaryStats(context, manifestController),
//                     ),
//
//                     // Manifest items list
//                     Expanded(
//                       child: Obx(() {
//                         if (manifestController.isLoading.value) {
//                           return Center(
//                             child: customLoader(AppColors.PRIMARY_COLOR),
//                           );
//                         }
//
//                         final items = manifestController.manifestItems;
//
//                         if (items.isEmpty) {
//                           return Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 const Icon(
//                                   Icons.event_busy,
//                                   size: 64,
//                                   color: Colors.grey,
//                                 ),
//                                 vSizedBox(height: 16.0),
//                                 Text(
//                                   'no_items_found'.tr,
//                                   style: const TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.grey,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ],
//                             ),
//                           );
//                         }
//
//                         return ListView.builder(
//                           controller: scrollController,
//                           itemCount: items.length,
//                           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                           itemBuilder: (context, index) {
//                             return _buildManifestItem(context, items[index]);
//                           },
//                         );
//                       }),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildMap() {
//     return Obx(() {
//       if (mapController.isLoading.value) {
//         return Center(child: customLoader(AppColors.PRIMARY_COLOR));
//       }
//
//       // Create a stable map ID
//       const String mapId = 'manifest_map';
//
//       return CustomGoogleMap(
//         key: const ValueKey(mapId),
//         height: double.infinity,
//         width: double.infinity,
//         markers: mapController.markers,
//         polylines: mapController.polylines,
//         initialCameraPosition: CameraPosition(
//           target: mapController.defaultLocation,
//           zoom: 12.0,
//         ),
//         showMyLocationButton: true,
//         showMyLocation: true,
//         onMapCreated: (controller) {
//           mapController.onMapCreated(controller);
//         },
//         onMyLocationButtonPressed: (position) {
//           mapController.currentLocation.value =
//               LatLng(position.latitude, position.longitude);
//         },
//         onTap: (position) {
//           // Clear selection when tapping the map
//           selectedItem.value = null;
//           mapController.clearSelectedRoute();
//         },
//       );
//     });
//   }
//
//   Widget _buildDateHeader(BuildContext context, ManifestController controller) {
//     final currentDate = controller.selectedDate.value;
//     final dateFormat = DateFormat('EEEE, d MMM yyyy');
//
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: AppColors.MANIFEST_DATE_BG.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.arrow_back_ios, size: 18),
//                 onPressed: () {
//                   // Go to previous day
//                   controller.setSelectedDate(
//                       currentDate.subtract(const Duration(days: 1)));
//                 },
//               ),
//               Text(
//                 dateFormat.format(currentDate),
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.PRIMARY_COLOR,
//                 ),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.arrow_forward_ios, size: 18),
//                 onPressed: () {
//                   // Go to next day
//                   controller.setSelectedDate(
//                       currentDate.add(const Duration(days: 1)));
//                 },
//               ),
//             ],
//           ),
//           Text(
//             '${controller.totalCount} ${controller.totalCount != 1 ? 'stops'.tr : 'stop'.tr}',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: AppColors.PRIMARY_COLOR,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSummaryStats(
//       BuildContext context, ManifestController controller) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Theme.of(context).cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatItem(
//             context,
//             'total'.tr,
//             controller.totalCount.toString(),
//             Icons.assignment,
//             AppColors.PRIMARY_COLOR,
//           ),
//           _buildStatItem(
//             context,
//             'completed'.tr,
//             controller.getCountByStatus('completed').toString(),
//             Icons.check_circle,
//             AppColors.COMPLETED_COLOR,
//           ),
//           _buildStatItem(
//             context,
//             'pending'.tr,
//             controller.getCountByStatus('pending').toString(),
//             Icons.pending_actions,
//             AppColors.PENDING_COLOR,
//           ),
//           _buildStatItem(
//             context,
//             'cancelled'.tr,
//             controller.getCountByStatus('cancelled').toString(),
//             Icons.cancel,
//             AppColors.CANCELLED_COLOR,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStatItem(
//     BuildContext context,
//     String label,
//     String value,
//     IconData icon,
//     Color color,
//   ) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(
//             icon,
//             color: color,
//             size: 18,
//           ),
//         ),
//         vSizedBox(height: 4.0),
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10,
//             color: Theme.of(context).textTheme.bodySmall?.color,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildManifestItem(BuildContext context, ManifestItem item) {
//     // Define status colors
//     final Map<String, Color> statusColors = {
//       'pending': AppColors.PENDING_COLOR,
//       'cancelled': AppColors.CANCELLED_COLOR,
//       'completed': AppColors.COMPLETED_COLOR,
//     };
//
//     final Color statusColor = statusColors[item.status] ?? Colors.grey;
//     final DateFormat timeFormat = DateFormat('HH:mm');
//
//     // Check if this item is selected
//     bool isSelected = selectedItem.value?.id == item.id;
//
//     return GestureDetector(
//       onTap: () {
//         // When an item is selected:
//         // 1. Show the location on map
//         // 2. Generate road-following polyline to this location
//         if (selectedItem.value?.id == item.id) {
//           // If already selected, navigate to detail
//           // Get.to(() => ManifestDetailScreen(manifestItem: item),
//           //       transition: Transition.rightToLeft);
//         } else {
//           // First tap selects the item and shows its location
//           selectedItem.value = item;
//
//           // Update the map to show road-following polylines
//           if (item.latitude != null && item.longitude != null) {
//             final destination = LatLng(item.latitude!, item.longitude!);
//             mapController.showLocationOnMap(item, generateRoutes: true);
//             _sheetController.animateTo(
//               0.2, // Collapse sheet to minimum height
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeOut,
//             );
//           }
//         }
//       },
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? AppColors.PRIMARY_COLOR.withOpacity(0.1)
//               : Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: isSelected
//               ? Border.all(color: AppColors.PRIMARY_COLOR, width: 2)
//               : Border.all(color: Colors.grey.shade200),
//           boxShadow: [
//             BoxShadow(
//               color: isSelected
//                   ? AppColors.PRIMARY_COLOR.withOpacity(0.2)
//                   : Colors.black.withOpacity(0.05),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             // Header with ID and status
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 color: item.status == 'cancelled'
//                     ? AppColors.CANCELLED_COLOR.withOpacity(0.8)
//                     : item.status == 'completed'
//                         ? AppColors.COMPLETED_COLOR.withOpacity(0.8)
//                         : AppColors.PENDING_COLOR.withOpacity(0.8),
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(12),
//                   topRight: Radius.circular(12),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     '${'job'.tr} #${item.id}',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       item.status.capitalize!,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Content
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 children: [
//                   // Type icon
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: statusColor.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       item.type == 'Delivery'
//                           ? Icons.local_shipping
//                           : Icons.store,
//                       color: statusColor,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//
//                   // Details
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               item.type,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                             Text(
//                               timeFormat.format(item.dateTime),
//                               style: const TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                         vSizedBox(height: 4.0),
//                         Text(
//                           item.location,
//                           style: const TextStyle(
//                             fontSize: 14,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         vSizedBox(height: 4.0),
//                         Text(
//                           item.customerName,
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey.shade600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // Arrow
//                   const Icon(
//                     Icons.arrow_forward_ios,
//                     size: 18,
//                     color: Colors.grey,
//                   ),
//                 ],
//               ),
//             ),
//
//             // Action row - only for selected items
//             if (isSelected)
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(12),
//                     bottomRight: Radius.circular(12),
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     TextButton.icon(
//                       icon: const Icon(Icons.directions),
//                       label: Text('directions'.tr),
//                       onPressed: () {
//                         // Calculate route and show on map
//                         mapController.showLocationOnMap(item,
//                             generateRoutes: true);
//                       },
//                       style: TextButton.styleFrom(
//                         foregroundColor: AppColors.PRIMARY_COLOR,
//                       ),
//                     ),
//                     TextButton.icon(
//                       icon: const Icon(Icons.info_outline),
//                       label: Text('details'.tr),
//                       onPressed: () {
//                         // Navigate to detail screen
//                         // Get.to(() => ManifestDetailScreen(manifestItem: item),
//                         //     transition: Transition.rightToLeft);
//                       },
//                       style: TextButton.styleFrom(
//                         foregroundColor: AppColors.PRIMARY_COLOR,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
