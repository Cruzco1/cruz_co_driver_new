// import 'package:dropper/utils/app_imports/app_imports.dart';
// import 'package:dropper/utils/widgets/custom_google_map.dart';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';

// class MapScreenExample extends StatefulWidget {
//   const MapScreenExample({Key? key}) : super(key: key);

//   @override
//   State<MapScreenExample> createState() => _MapScreenExampleState();
// }

// class _MapScreenExampleState extends State<MapScreenExample> {
//   final Set<Marker> _markers = {};
//   final Set<Polyline> _polylines = {};
//   GoogleMapController? _mapController;
//   Position? _currentPosition;
//   LatLng? _destination;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _initializeMap();
//   }

//   Future<void> _initializeMap() async {
//     setState(() {
//       _isLoading = true;
//     });

//     // Get the current position
//     _currentPosition = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high
//     );

//     // Create marker for the current location
//     if (_currentPosition != null) {
//       _markers.add(
//         Marker(
//           markerId: const MarkerId('current_location'),
//           position: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
//           infoWindow: InfoWindow(
//             title: 'current_location'.tr,
//             snippet: 'your_location'.tr,
//           ),
//         ),
//       );
//     }

//     setState(() {
//       _isLoading = false;
//     });
//   }

//   void _addDestinationMarker(LatLng position) {
//     setState(() {
//       // Remove previous destination marker if exists
//       _markers.removeWhere((marker) => marker.markerId.value == 'destination');
      
//       // Add new destination marker
//       _markers.add(
//         Marker(
//           markerId: const MarkerId('destination'),
//           position: position,
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//           infoWindow: InfoWindow(
//             title: 'destination'.tr,
//             snippet: 'tap_to_navigate'.tr,
//           ),
//         ),
//       );
      
//       _destination = position;
      
//       // Create a simple straight line polyline between current location and destination
//       if (_currentPosition != null) {
//         _polylines.clear();
//         _polylines.add(
//           Polyline(
//             polylineId: const PolylineId('route'),
//             color: Theme.of(context).primaryColor,
//             width: 5,
//             patterns: [PatternItem.dash(20), PatternItem.gap(10)],
//             points: [
//               LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
//               position,
//             ],
//           ),
//         );
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('map_screen'.tr),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 // Map container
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
//                   onTap: (position) {
//                     _addDestinationMarker(position);
//                   },
//                   onMyLocationButtonPressed: (position) {
//                     setState(() {
//                       _currentPosition = position;
                      
//                       // Update current location marker
//                       _markers.removeWhere((marker) => marker.markerId.value == 'current_location');
//                       _markers.add(
//                         Marker(
//                           markerId: const MarkerId('current_location'),
//                           position: LatLng(position.latitude, position.longitude),
//                           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
//                           infoWindow: InfoWindow(
//                             title: 'current_location'.tr,
//                             snippet: 'your_location'.tr,
//                           ),
//                         ),
//                       );
                      
//                       // Update polyline if destination is set
//                       if (_destination != null) {
//                         _polylines.clear();
//                         _polylines.add(
//                           Polyline(
//                             polylineId: const PolylineId('route'),
//                             color: Theme.of(context).primaryColor,
//                             width: 5,
//                             patterns: [PatternItem.dash(20), PatternItem.gap(10)],
//                             points: [
//                               LatLng(position.latitude, position.longitude),
//                               _destination!,
//                             ],
//                           ),
//                         );
//                       }
//                     });
//                   },
//                 ),
                
//                 // Information panel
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
//                         Text(
//                           'location_details'.tr,
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Theme.of(context).textTheme.bodyLarge?.color,
//                           ),
//                         ),
//                         vSizedBox(height: 12.0),
//                         if (_currentPosition != null)
//                           Row(
//                             children: [
//                               Icon(
//                                 Icons.my_location,
//                                 color: Theme.of(context).primaryColor,
//                               ),
//                               hSizedBox(width: 8.0),
//                               Expanded(
//                                 child: Text(
//                                   'Lat: ${_currentPosition!.latitude.toStringAsFixed(6)}, '
//                                   'Lng: ${_currentPosition!.longitude.toStringAsFixed(6)}',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Theme.of(context).textTheme.bodyMedium?.color,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         if (_destination != null) ...[
//                           vSizedBox(height: 12.0),
//                           Row(
//                             children: [
//                               Icon(
//                                 Icons.location_on,
//                                 color: Colors.red,
//                               ),
//                               hSizedBox(width: 8.0),
//                               Expanded(
//                                 child: Text(
//                                   'Lat: ${_destination!.latitude.toStringAsFixed(6)}, '
//                                   'Lng: ${_destination!.longitude.toStringAsFixed(6)}',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Theme.of(context).textTheme.bodyMedium?.color,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                         const Spacer(),
//                         if (_destination != null)
//                           ElevatedButton(
//                             onPressed: () {
//                               // Navigate to destination
//                               Get.snackbar(
//                                 'navigation_started'.tr,
//                                 'navigating_to_destination'.tr,
//                                 snackPosition: SnackPosition.BOTTOM,
//                               );
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Theme.of(context).primaryColor,
//                               foregroundColor: Colors.white,
//                               minimumSize: const Size(double.infinity, 50),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: Text('start_navigation'.tr),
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
