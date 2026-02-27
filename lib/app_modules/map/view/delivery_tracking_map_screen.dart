// import 'dart:async';

// import 'package:dropper/utils/app_imports/app_imports.dart';
// import 'package:dropper/utils/widgets/custom_google_map.dart';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';

// class DeliveryTrackingMapScreen extends StatefulWidget {
//   final String orderId;
//   final LatLng pickupLocation;
//   final LatLng dropoffLocation;
//   final String pickupAddress;
//   final String dropoffAddress;
//   final String customerName;
  
//   const DeliveryTrackingMapScreen({
//     Key? key,
//     required this.orderId,
//     required this.pickupLocation,
//     required this.dropoffLocation,
//     required this.pickupAddress,
//     required this.dropoffAddress,
//     required this.customerName,
//   }) : super(key: key);

//   @override
//   State<DeliveryTrackingMapScreen> createState() => _DeliveryTrackingMapScreenState();
// }

// class _DeliveryTrackingMapScreenState extends State<DeliveryTrackingMapScreen> {
//   final Set<Marker> _markers = {};
//   final Set<Polyline> _polylines = {};
//   GoogleMapController? _mapController;
//   Position? _currentPosition;
//   Timer? _positionUpdateTimer;
//   bool _isLoading = true;
//   bool _hasStartedDelivery = false;
//   bool _hasArrivedAtPickup = false;
//   bool _hasCompletedDelivery = false;
  
//   // For simulating driver's progress
//   double _progressPercentage = 0.0;
  
//   @override
//   void initState() {
//     super.initState();
//     _initializeMap();
//   }
  
//   @override
//   void dispose() {
//     _positionUpdateTimer?.cancel();
//     super.dispose();
//   }
  
//   Future<void> _initializeMap() async {
//     setState(() {
//       _isLoading = true;
//     });
    
//     // Get current position
//     _currentPosition = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high
//     );
    
//     // Add markers for pickup, dropoff and current location
//     _setupMarkers();
    
//     // Create polyline between locations
//     _setupPolyline();
    
//     // Set up periodic position updates
//     _startPositionUpdates();
    
//     setState(() {
//       _isLoading = false;
//     });
//   }
  
//   void _setupMarkers() {
//     // Current location marker
//     if (_currentPosition != null) {
//       _markers.add(
//         Marker(
//           markerId: const MarkerId('current_location'),
//           position: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
//           infoWindow: InfoWindow(
//             title: 'your_location'.tr,
//             snippet: 'current_position'.tr,
//           ),
//         ),
//       );
//     }
    
//     // Pickup location marker
//     _markers.add(
//       Marker(
//         markerId: const MarkerId('pickup'),
//         position: widget.pickupLocation,
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
//         infoWindow: InfoWindow(
//           title: 'pickup_point'.tr,
//           snippet: widget.pickupAddress,
//         ),
//       ),
//     );
    
//     // Dropoff location marker
//     _markers.add(
//       Marker(
//         markerId: const MarkerId('dropoff'),
//         position: widget.dropoffLocation,
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         infoWindow: InfoWindow(
//           title: 'dropoff_point'.tr,
//           snippet: widget.dropoffAddress,
//         ),
//       ),
//     );
//   }
  
//   void _setupPolyline() {
//     if (_currentPosition == null) return;
    
//     // Create a polyline that connects current location -> pickup -> dropoff
//     _polylines.add(
//       Polyline(
//         polylineId: const PolylineId('delivery_route'),
//         color: Colors.blue,
//         width: 5,
//         points: _hasArrivedAtPickup 
//             ? [
//                 LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
//                 widget.dropoffLocation,
//               ]
//             : [
//                 LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
//                 widget.pickupLocation,
//                 widget.dropoffLocation,
//               ],
//       ),
//     );
//   }
  
//   void _startPositionUpdates() {
//     // Update position every 10 seconds
//     _positionUpdateTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
//       if (!mounted) return;
      
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high
//       );
      
//       setState(() {
//         _currentPosition = position;
        
//         // Update current location marker
//         _markers.removeWhere((marker) => marker.markerId.value == 'current_location');
//         _markers.add(
//           Marker(
//             markerId: const MarkerId('current_location'),
//             position: LatLng(position.latitude, position.longitude),
//             icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
//             infoWindow: InfoWindow(
//               title: 'your_location'.tr,
//               snippet: 'current_position'.tr,
//             ),
//           ),
//         );
        
//         // Update polyline
//         _setupPolyline();
        
//         // Simulate progress
//         _updateProgress();
        
//         // Check if arrived at pickup
//         if (!_hasArrivedAtPickup && _isNearLocation(widget.pickupLocation)) {
//           _hasArrivedAtPickup = true;
//           _showArrivalNotification(true);
//         }
        
//         // Check if arrived at dropoff
//         if (_hasArrivedAtPickup && !_hasCompletedDelivery && _isNearLocation(widget.dropoffLocation)) {
//           _hasCompletedDelivery = true;
//           _showArrivalNotification(false);
//         }
//       });
//     });
//   }
  
//   bool _isNearLocation(LatLng location) {
//     if (_currentPosition == null) return false;
    
//     // Calculate distance in meters
//     double distanceInMeters = Geolocator.distanceBetween(
//       _currentPosition!.latitude,
//       _currentPosition!.longitude,
//       location.latitude,
//       location.longitude
//     );
    
//     // Return true if within 100 meters
//     return distanceInMeters < 100;
//   }
  
//   void _showArrivalNotification(bool isPickup) {
//     Get.snackbar(
//       isPickup ? 'arrived_at_pickup'.tr : 'arrived_at_dropoff'.tr,
//       isPickup 
//           ? 'you_have_arrived_at_pickup_point'.tr
//           : 'you_have_arrived_at_delivery_destination'.tr,
//       snackPosition: SnackPosition.TOP,
//       backgroundColor: Theme.of(context).primaryColor.withOpacity(0.8),
//       colorText: Colors.white,
//       duration: const Duration(seconds: 5),
//     );
//   }
  
//   void _updateProgress() {
//     if (!_hasStartedDelivery) return;
    
//     double distanceToDestination;
//     double totalDistance;
    
//     if (_currentPosition == null) return;
    
//     if (!_hasArrivedAtPickup) {
//       // Calculate progress to pickup
//       double distanceToPickup = Geolocator.distanceBetween(
//         _currentPosition!.latitude,
//         _currentPosition!.longitude,
//         widget.pickupLocation.latitude,
//         widget.pickupLocation.longitude
//       );
      
//       double initialToPickupDistance = Geolocator.distanceBetween(
//         widget.pickupLocation.latitude,
//         widget.pickupLocation.longitude,
//         widget.dropoffLocation.latitude,
//         widget.dropoffLocation.longitude
//       );
      
//       distanceToDestination = distanceToPickup;
//       totalDistance = initialToPickupDistance;
      
//       // Percentage calculation (inverted as we approach)
//       double pickupProgress = 1 - (distanceToDestination / totalDistance).clamp(0.0, 1.0);
//       _progressPercentage = pickupProgress * 0.5; // First half of progress is pickup
//     } else {
//       // Calculate progress to dropoff
//       double distanceToDropoff = Geolocator.distanceBetween(
//         _currentPosition!.latitude,
//         _currentPosition!.longitude,
//         widget.dropoffLocation.latitude,
//         widget.dropoffLocation.longitude
//       );
      
//       double pickupToDropoffDistance = Geolocator.distanceBetween(
//         widget.pickupLocation.latitude,
//         widget.pickupLocation.longitude,
//         widget.dropoffLocation.latitude,
//         widget.dropoffLocation.longitude
//       );
      
//       distanceToDestination = distanceToDropoff;
//       totalDistance = pickupToDropoffDistance;
      
//       // Percentage calculation (inverted as we approach)
//       double dropoffProgress = 1 - (distanceToDestination / totalDistance).clamp(0.0, 1.0);
//       _progressPercentage = 0.5 + (dropoffProgress * 0.5); // Second half of progress is dropoff
//     }
    
//     // Ensure progress stays within bounds
//     _progressPercentage = _progressPercentage.clamp(0.0, 1.0);
    
//     if (_progressPercentage >= 1.0) {
//       _hasCompletedDelivery = true;
//     }
//   }
  
//   void _startDelivery() {
//     setState(() {
//       _hasStartedDelivery = true;
//     });
    
//     // Start initial progress calculation
//     _updateProgress();
    
//     Get.snackbar(
//       'delivery_started'.tr,
//       'you_have_started_the_delivery'.tr,
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: Theme.of(context).primaryColor.withOpacity(0.8),
//       colorText: Colors.white,
//     );
//   }
  
//   void _completeDelivery() {
//     // In a real app, this would update the order status in the backend
//     Get.defaultDialog(
//       title: 'delivery_completed'.tr,
//       middleText: 'delivery_completed_successfully'.tr,
//       textConfirm: 'ok'.tr,
//       confirmTextColor: Colors.white,
//       buttonColor: Theme.of(context).primaryColor,
//       onConfirm: () {
//         Get.back(); // Close dialog
//         Get.back(); // Return to previous screen
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('delivery_tracking'.tr + ' #${widget.orderId}'),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: _isLoading 
//           ? Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 // Map view
//                 CustomGoogleMap(
//                   height: MediaQuery.of(context).size.height * 0.6,
//                   markers: _markers,
//                   polylines: _polylines,
//                   initialCameraPosition: _currentPosition != null
//                       ? CameraPosition(
//                           target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
//                           zoom: 15,
//                         )
//                       : null,
//                   showMyLocationButton: true,
//                   showMyLocation: true,
//                   onMapCreated: (controller) {
//                     _mapController = controller;
//                   },
//                   onMyLocationButtonPressed: (position) {
//                     setState(() {
//                       _currentPosition = position;
//                       // Update marker and polyline
//                       _setupMarkers();
//                       _setupPolyline();
//                     });
//                   },
//                 ),
                
//                 // Delivery info panel
//                 Expanded(
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Theme.of(context).cardColor,
//                       borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 10,
//                           offset: const Offset(0, -5),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 color: Theme.of(context).primaryColor.withOpacity(0.2),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 Icons.local_shipping,
//                                 color: Theme.of(context).primaryColor,
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'deliver_to'.tr,
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
//                                   ),
//                                 ),
//                                 Text(
//                                   widget.customerName,
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                     color: Theme.of(context).textTheme.bodyLarge?.color,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const Spacer(),
//                             Icon(
//                               Icons.phone,
//                               color: Theme.of(context).primaryColor,
//                             ),
//                           ],
//                         ),
//                         vSizedBox(height: 16.0),
                        
//                         // Progress bar
//                         if (_hasStartedDelivery) ...[
//                           Text(
//                             'delivery_progress'.tr,
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                               color: Theme.of(context).textTheme.bodyLarge?.color,
//                             ),
//                           ),
//                           vSizedBox(height: 8.0),
//                           LinearProgressIndicator(
//                             value: _progressPercentage,
//                             backgroundColor: Colors.grey.shade200,
//                             valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
//                           ),
//                           vSizedBox(height: 4.0),
//                           Text(
//                             '${(_progressPercentage * 100).toStringAsFixed(0)}%',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Theme.of(context).primaryColor,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           vSizedBox(height: 16.0),
//                         ],
                        
//                         // Status display
//                         Row(
//                           children: [
//                             Icon(
//                               _hasArrivedAtPickup ? Icons.check_circle : Icons.radio_button_unchecked,
//                               color: _hasArrivedAtPickup ? Colors.green : Colors.grey,
//                               size: 20,
//                             ),
//                             hSizedBox(width: 8.0),
//                             Text(
//                               'pickup'.tr,
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: _hasArrivedAtPickup ? Colors.green : Colors.grey,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             const Spacer(),
//                             Icon(
//                               _hasCompletedDelivery ? Icons.check_circle : Icons.radio_button_unchecked,
//                               color: _hasCompletedDelivery ? Colors.green : Colors.grey,
//                               size: 20,
//                             ),
//                             hSizedBox(width: 8.0),
//                             Text(
//                               'dropoff'.tr,
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: _hasCompletedDelivery ? Colors.green : Colors.grey,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ],
//                         ),
                        
//                         const Spacer(),
                        
//                         // Action button
//                         if (_hasCompletedDelivery)
//                           ElevatedButton(
//                             onPressed: _completeDelivery,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Theme.of(context).primaryColor,
//                               foregroundColor: Colors.white,
//                               minimumSize: const Size(double.infinity, 50),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: Text('complete_delivery'.tr),
//                           )
//                         else if (_hasArrivedAtPickup)
//                           ElevatedButton(
//                             onPressed: () {
//                               setState(() {
//                                 // In a real app, this would update the status in the backend
//                               });
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Theme.of(context).primaryColor,
//                               foregroundColor: Colors.white,
//                               minimumSize: const Size(double.infinity, 50),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: Text('navigate_to_dropoff'.tr),
//                           )
//                         else if (_hasStartedDelivery)
//                           ElevatedButton(
//                             onPressed: () {
//                               setState(() {
//                                 // In a real app, this would update the status in the backend
//                               });
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Theme.of(context).primaryColor,
//                               foregroundColor: Colors.white,
//                               minimumSize: const Size(double.infinity, 50),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: Text('navigate_to_pickup'.tr),
//                           )
//                         else
//                           ElevatedButton(
//                             onPressed: _startDelivery,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Theme.of(context).primaryColor,
//                               foregroundColor: Colors.white,
//                               minimumSize: const Size(double.infinity, 50),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: Text('start_delivery'.tr),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }
