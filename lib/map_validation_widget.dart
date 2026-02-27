import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dropper/config/constants/api_constants.dart';

class MapValidationWidget extends StatefulWidget {
  const MapValidationWidget({Key? key}) : super(key: key);

  @override
  State<MapValidationWidget> createState() => _MapValidationWidgetState();
}

class _MapValidationWidgetState extends State<MapValidationWidget> {
  final List<String> _validationResults = [];
  GoogleMapController? _mapController;
  bool _mapCreated = false;

  @override
  void initState() {
    super.initState();
    _runValidations();
  }

  void _runValidations() {
    // Validate API Key
    _addResult('API Key Check', ApiConstants.googleMapsApiKey.isNotEmpty ? 'PASS' : 'FAIL');
    _addResult('API Key Length', ApiConstants.googleMapsApiKey.length == 39 ? 'PASS' : 'FAIL (Expected 39 chars)');
    _addResult('API Key Format', ApiConstants.googleMapsApiKey.startsWith('AIza') ? 'PASS' : 'FAIL');
    
    // Test coordinates
    const testCoords = LatLng(37.7749, -122.4194);
    _addResult('Test Coordinates', '${testCoords.latitude}, ${testCoords.longitude}');
    
    // Add more results as needed
    setState(() {});
  }

  void _addResult(String test, String result) {
    _validationResults.add('$test: $result');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map Validation'),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          // Validation Results
          Container(
            height: 200,
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Validation Results:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _validationResults.length,
                    itemBuilder: (context, index) {
                      final result = _validationResults[index];
                      final color = result.contains('PASS') ? Colors.green : 
                                   result.contains('FAIL') ? Colors.red : Colors.blue;
                      return Text(
                        result,
                        style: TextStyle(color: color, fontSize: 12),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Map Status
          Container(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Map Created: ${_mapCreated ? "YES" : "NO"}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: _mapCreated ? Colors.green : Colors.red,
              ),
            ),
          ),
          
          // Simple GoogleMap
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(37.7749, -122.4194),
                    zoom: 13.0,
                  ),
                  onMapCreated: (GoogleMapController controller) {
                    _mapController = controller;
                    setState(() {
                      _mapCreated = true;
                    });
                    _addResult('Map Creation', 'SUCCESS');
                    print('MapValidationWidget: GoogleMap created successfully!');
                  },
                  myLocationEnabled: false, // Disable to avoid permission issues
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: true,
                ),
              ),
            ),
          ),
          
          // Test Buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      _validationResults.clear();
                      _runValidations();
                    },
                    child: const Text('Re-validate'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _mapController != null ? () {
                      _mapController!.animateCamera(
                        CameraUpdate.newLatLng(const LatLng(40.7128, -74.0060)), // NYC
                      );
                    } : null,
                    child: const Text('Go to NYC'),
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
