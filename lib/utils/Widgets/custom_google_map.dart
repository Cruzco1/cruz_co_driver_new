import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../app_imports/app_imports.dart';
import '../services/controller/custom_map_controller.dart';
import '../../config/constants/api_constants.dart';

class CustomGoogleMap extends StatefulWidget {
  final double height;
  final double? width;
  final Set<Marker>? markers;
  final Set<Polyline>? polylines;
  final CameraPosition initialCameraPosition;
  final bool showMyLocationButton;
  final bool showMyLocation;
  final Function(GoogleMapController)? onMapCreated;
  final Function(CameraPosition)? onCameraMove;
  final Function(LatLng)? onTap;
  final Function(Position)? onMyLocationButtonPressed;
  final EdgeInsets padding;
  final MapType mapType;
  final bool zoomControlsEnabled;
  final bool zoomGesturesEnabled;

  const CustomGoogleMap({
    super.key,
    this.height = 300,
    this.width,
    this.markers,
    this.polylines,
    required this.initialCameraPosition,
    this.showMyLocationButton = true,
    this.showMyLocation = true,
    this.onMapCreated,
    this.onCameraMove,
    this.onTap,
    this.onMyLocationButtonPressed,
    this.padding = EdgeInsets.zero,
    this.mapType = MapType.normal,
    this.zoomControlsEnabled = true,
    this.zoomGesturesEnabled = true,
  });

  @override
  State<CustomGoogleMap> createState() => _CustomGoogleMapState();
}

class _CustomGoogleMapState extends State<CustomGoogleMap> {
  late final String _uniqueId;
  late final CustomGoogleMapController _controller;
  bool _isInitialized = false;
  String _mapStyle = '';

  @override
  void initState() {
    super.initState();
    _uniqueId =
        'map_${widget.key?.toString() ?? hashCode}_${DateTime.now().millisecondsSinceEpoch}';

    _initializeController();
  }

  Future<void> _initializeController() async {
    try {
      // Pehle map style load karo
      try {
        _mapStyle = await rootBundle.loadString('assets/map_styles/uber.json');
        debugPrint('Map style loaded successfully');
      } catch (e) {
        debugPrint('Error loading map style: $e');
        // Agar style load nahi ho, continue karo without style
        _mapStyle = '';
      }

      // Check if controller already exists and clean it up
      if (Get.isRegistered<CustomGoogleMapController>(tag: _uniqueId)) {
        try {
          Get.delete<CustomGoogleMapController>(tag: _uniqueId);
          debugPrint('Cleaned up existing controller with tag: $_uniqueId');
        } catch (e) {
          debugPrint('Error cleaning up existing controller: $e');
        }
      }

      // Create new controller
      _controller = Get.put(
        CustomGoogleMapController(
          initialMarkers: widget.markers,
          initialPolylines: widget.polylines,
        ),
        tag: _uniqueId,
        permanent: false,
      );

      // Ab initialized flag set karo
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
      debugPrint('Created new map controller with tag: $_uniqueId');
    } catch (e) {
      debugPrint('Error initializing controller: $e');
      // Agar error ho to bhi map show karo (without style)
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    }
  }

  @override
  void didUpdateWidget(CustomGoogleMap oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update markers and polylines if they changed
    if (_isInitialized) {
      if (widget.markers != null && widget.markers != oldWidget.markers) {
        _controller.updateMarkers(widget.markers!);
      }
      if (widget.polylines != null && widget.polylines != oldWidget.polylines) {
        _controller.updatePolylines(widget.polylines!);
      }
    }
  }

  @override
  void dispose() {
    try {
      if (Get.isRegistered<CustomGoogleMapController>(tag: _uniqueId)) {
        Get.delete<CustomGoogleMapController>(tag: _uniqueId);
        debugPrint('Disposed map controller with tag: $_uniqueId');
      }
    } catch (e) {
      debugPrint('Error disposing controller: $e');
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Container(
        height: widget.height,
        width: widget.width ?? Get.width,
        color: Colors.grey[200],
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    debugPrint(
        'CustomGoogleMap: Building with height: ${widget.height}, width: ${widget.width}');
    debugPrint(
        'CustomGoogleMap: initialCameraPosition target: ${widget.initialCameraPosition.target}');
    debugPrint(
        'CustomGoogleMap: API Key configured: ${ApiConstants.googleMapsApiKey.isNotEmpty}');

    if (ApiConstants.googleMapsApiKey.isEmpty) {
      return Container(
        height: widget.height,
        width: widget.width ?? Get.width,
        color: Colors.red[100],
        child: const Center(
          child: Text(
            'Google Maps API key is missing. Please configure it in ApiConstants.',
            style: TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Container(
      height: widget.height,
      width: widget.width ?? Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            GetBuilder<CustomGoogleMapController>(
              tag: _uniqueId,
              id: 'map_$_uniqueId',
              builder: (controller) {
                final target = widget.initialCameraPosition.target;
                if (target.latitude == 0.0 && target.longitude == 0.0) {
                  debugPrint(
                      'CustomGoogleMap: Invalid initialCameraPosition detected, showing fallback');
                  return Container(
                    height: widget.height,
                    width: widget.width ?? Get.width,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text(
                            'Loading Map...',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                debugPrint(
                    'CustomGoogleMap: Creating GoogleMap with position: ${widget.initialCameraPosition.target}');

                try {
                  return GoogleMap(
                    key: ValueKey('google_map_$_uniqueId'),
                    mapType: widget.mapType,
                    initialCameraPosition: widget.initialCameraPosition,
                    markers: controller.markers,
                    polylines: controller.polylines,
                    padding: widget.padding,
                    myLocationEnabled: widget.showMyLocation,
                    myLocationButtonEnabled: false,
                    scrollGesturesEnabled: true,
                    tiltGesturesEnabled: false,
                    zoomControlsEnabled: widget.zoomControlsEnabled,
                    zoomGesturesEnabled: widget.zoomGesturesEnabled,
                    indoorViewEnabled: true,
                    onMapCreated: (GoogleMapController mapController) {
                      debugPrint(
                          'GoogleMap created successfully with tag: $_uniqueId');

                      // Map style apply karo agar available ho
                      if (_mapStyle.isNotEmpty) {
                        try {
                          mapController.setMapStyle(_mapStyle);
                          debugPrint('Map style applied successfully');
                        } catch (e) {
                          debugPrint('Error setting map style: $e');
                          // Style error ko silently handle karo, map kaam karega
                        }
                      }

                      // Controller aur callback call karo
                      try {
                        controller.onMapCreated(mapController);
                        if (widget.onMapCreated != null) {
                          widget.onMapCreated!(mapController);
                        }
                      } catch (e) {
                        debugPrint('Error in onMapCreated callback: $e');
                        customSnackBar(title: 'Map initialization failed: $e');
                      }
                    },
                    onCameraMove: widget.onCameraMove,
                    onTap: widget.onTap,
                    gestureRecognizers: Set()
                      ..add(Factory<OneSequenceGestureRecognizer>(
                          () => EagerGestureRecognizer()))
                      ..add(Factory<PanGestureRecognizer>(
                          () => PanGestureRecognizer()))
                      ..add(Factory<ScaleGestureRecognizer>(
                          () => ScaleGestureRecognizer()))
                      ..add(Factory<TapGestureRecognizer>(
                          () => TapGestureRecognizer()))
                      ..add(Factory<VerticalDragGestureRecognizer>(
                          () => VerticalDragGestureRecognizer())),
                  );
                } catch (e) {
                  debugPrint('Error creating GoogleMap: $e');
                  return Container(
                    height: widget.height,
                    width: widget.width ?? Get.width,
                    color: Colors.red[100],
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 48),
                          const SizedBox(height: 16),
                          Text(
                            'Map Error: $e',
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                          ElevatedButton(
                            onPressed: () {
                              controller.update(['map_$_uniqueId']);
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
            if (widget.showMyLocationButton)
              Positioned(
                right: 10,
                bottom: 60,
                child: FloatingActionButton(
                  mini: true,
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: AppColors.WHITE_COLOR,
                  onPressed: () {
                    _controller.getCurrentLocation(
                      onMyLocationButtonPressed:
                          widget.onMyLocationButtonPressed,
                    );
                  },
                  child: const Icon(Icons.my_location),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
