import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class TestMapWidget extends StatefulWidget {
  const TestMapWidget({Key? key}) : super(key: key);

  @override
  State<TestMapWidget> createState() => _TestMapWidgetState();
}

class _TestMapWidgetState extends State<TestMapWidget> {
  GoogleMapController? _mapController;
  String _status = 'Initializing...';
  bool _permissionsGranted = false;
  bool _isLoading = true;
  Position? _currentPosition;

  // Fallback location: San Francisco
  final LatLng _defaultLocation = const LatLng(37.7749, -122.4194);

  @override
  void initState() {
    super.initState();
    _checkPermissionsAndLocation();
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _checkPermissionsAndLocation() async {
    setState(() {
      _status = 'Checking permissions...';
      _isLoading = true;
    });

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      debugPrint('Permission status: $permission');

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever ||
          permission == LocationPermission.unableToDetermine) {
        setState(() {
          _permissionsGranted = false;
          _status = 'Permission denied. Using default location.';
          _isLoading = false;
        });
        return;
      }

      _permissionsGranted = true;
      _status = 'Permission granted. Getting location...';

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      debugPrint('Got location: ${position.latitude}, ${position.longitude}');

      setState(() {
        _currentPosition = position;
        _status =
            'Location: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
        _isLoading = false;
      });

      if (_mapController != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(position.latitude, position.longitude),
          ),
        );
      }
    } catch (e) {
      debugPrint('Location error: $e');
      setState(() {
        _status = 'Error getting location. Using default.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final LatLng cameraTarget = _currentPosition != null
        ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
        : _defaultLocation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Google Map'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            width: Get.width,
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Status: $_status'),
                const SizedBox(height: 8),
                Text('Permissions: ${_permissionsGranted ? "Granted" : "Denied"}'),
                if (_currentPosition != null)
                  Text(
                    'Current Location: ${_currentPosition!.latitude.toStringAsFixed(4)}, ${_currentPosition!.longitude.toStringAsFixed(4)}',
                  ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: GoogleMap(
                         liteModeEnabled: false,
                        initialCameraPosition: CameraPosition(
                          target: cameraTarget,
                          zoom: 14.0,
                        ),
                        myLocationEnabled: _permissionsGranted,
                        myLocationButtonEnabled: _permissionsGranted,
                        onMapCreated: (controller) {
                          _mapController = controller;
                          setState(() {
                            _status = 'Map created successfully!';
                          });
                        },
                        onTap: (LatLng latLng) {
                          setState(() {
                            _status = 'Tapped at: ${latLng.latitude.toStringAsFixed(4)}, ${latLng.longitude.toStringAsFixed(4)}';
                          });
                        },
                      ),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _checkPermissionsAndLocation,
                    child: const Text('Refresh Location'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_mapController != null) {
                        await _mapController!.animateCamera(
                          CameraUpdate.newLatLng(_defaultLocation),
                        );
                        setState(() {
                          _status = 'Moved to San Francisco';
                        });
                      }
                    },
                    child: const Text('Go to SF'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
