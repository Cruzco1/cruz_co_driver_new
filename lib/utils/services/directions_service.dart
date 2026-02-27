import 'dart:convert';
import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:dropper/config/constants/api_constants.dart';

class DirectionsService {
  static final Map<String, List<LatLng>> _routeCache = {};

  static String _createCacheKey(LatLng origin, LatLng destination) =>
      '${origin.latitude.toStringAsFixed(4)},${origin.longitude.toStringAsFixed(4)}-${destination.latitude.toStringAsFixed(4)},${destination.longitude.toStringAsFixed(4)}';

  /// Gets a route between two points using Google Directions API with caching and simplification
  static Future<List<LatLng>> getRouteCoordinatesFromDirectionsApi(
      LatLng origin,
      LatLng destination,
      ) async {
    final cacheKey = _createCacheKey(origin, destination);
    if (_routeCache.containsKey(cacheKey)) {
      debugPrint('Using cached route for $cacheKey');
      return _routeCache[cacheKey]!;
    }

    // Routes API Base URL
    // Make sure ApiConstants.routesApiBaseUrl points to 'https://routes.googleapis.com/directions/v2:computeRoutes'
    final String routesApiBaseUrl = 'https://routes.googleapis.com/directions/v2:computeRoutes';

    // Request Body for Routes API
    final Map<String, dynamic> requestBody = {
      "origin": {
        "location": {
          "latLng": {
            "latitude": origin.latitude,
            "longitude": origin.longitude,
          }
        }
      },
      "destination": {
        "location": {
          "latLng": {
            "latitude": destination.latitude,
            "longitude": destination.longitude,
          }
        }
      },
      "travelMode": "DRIVE", // Or 'BICYCLE', 'WALK', 'TWO_WHEELER'
      "routingPreference": "TRAFFIC_AWARE", // Or "TRAFFIC_UNAWARE", "TRAFFIC_AWARE_OPTIMAL"
      "computeAlternativeRoutes": false, // Equivalent to alternatives=false
      "languageCode": "en-US", // Optional: specify language for text
      "units": "METRIC", // Optional: specify units (METRIC or IMPERIAL)
      // Add other options as needed, e.g., 'polylineQuality': 'HIGH_QUALITY'
      // For eco-friendly routing: "extraComputations": ["FUEL_CONSUMPTION"]
    };

    try {
      final response = await http.post(
        Uri.parse('$routesApiBaseUrl?key=${ApiConstants.googleMapsApiKey}'),
        headers: {
          'Content-Type': 'application/json',
          // Important: Specify the fields you want in the response.
          // This is called "Field Masking" and is crucial for efficiency with the Routes API.
          // We only need the encoded polyline.
          'X-Goog-FieldMask': 'routes.polyline.encodedPolyline',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        debugPrint('HTTP error for Routes API: ${response.statusCode}');
        debugPrint('Response body: ${response.body}'); // Log the error body
        throw Exception('HTTP error ${response.statusCode} from Routes API: ${response.body}');
      }

      final data = jsonDecode(response.body);

      // Routes API structure check
      if (data['routes'] == null || data['routes'].isEmpty) {
        debugPrint('Routes API: No routes found or invalid response structure.');
        debugPrint('Response data: $data');
        throw Exception('Routes API: No routes found or invalid response.');
      }else{
        debugPrint('Api Response data: $data');
      }

      // The polyline is now in `encodedPolyline`
      final polyline = data['routes'][0]['polyline']['encodedPolyline'];
      if (polyline == null || polyline.isEmpty) {
        debugPrint('Routes API: Polyline not found in response.');
        debugPrint('Response data: $data');
        throw Exception('Routes API: Polyline not found.');
      }

      // Decode polylines in an isolate
      final polylineCoordinates = await compute<String, List<LatLng>>(_decodePolyline, polyline);

      // Simplify the polyline to reduce points
      final simplifiedCoordinates = simplifyPolyline(polylineCoordinates, tolerance: 0.0005);

      _routeCache[cacheKey] = simplifiedCoordinates;
      return simplifiedCoordinates;

    } on TimeoutException catch (_) {
      debugPrint('Routes API Request timed out.');
      return [];
    } catch (e) {
      debugPrint('Routes API fetch error: $e');
      return [];
    }
  }

  // static Future<List<LatLng>> getRouteCoordinatesFromDirectionsApi(
  //   LatLng origin,
  //   LatLng destination,
  // ) async {
  //   final cacheKey = _createCacheKey(origin, destination);
  //   if (_routeCache.containsKey(cacheKey)) {
  //     debugPrint('Using cached route for $cacheKey');
  //     return _routeCache[cacheKey]!;
  //   }
  //
  //   final url = Uri.parse(
  //     '${ApiConstants.directionsApiBaseUrl}?'
  //     'origin=${origin.latitude},${origin.longitude}&'
  //     'destination=${destination.latitude},${destination.longitude}&'
  //     'mode=driving&departure_time=now&alternatives=false&key=${ApiConstants.googleMapsApiKey}',
  //
  //     // 'mode=driving&alternatives=false&key=${ApiConstants.googleMapsApiKey}',
  //
  //   );
  //
  //   try {
  //     final response = await http.get(url).timeout(const Duration(seconds: 10));
  //
  //     if (response.statusCode != 200) {
  //       debugPrint('HTTP error: ${response.statusCode}');
  //       throw Exception('HTTP error ${response.statusCode}');
  //     }
  //
  //     final data = jsonDecode(response.body);
  //     if (data['status'] != 'OK' || data['routes'].isEmpty) {
  //       debugPrint('API error: ${data['status']}');
  //       throw Exception('API returned status: ${data['status']}');
  //     }
  //
  //     final polyline = data['routes'][0]['overview_polyline']['points'];
  //     // Decode polylines in an isolate
  //     final polylineCoordinates = await compute<String, List<LatLng>>(_decodePolyline, polyline);
  //
  //     // Simplify the polyline to reduce points
  //     // final simplifiedCoordinates = simplifyPolyline(polylineCoordinates, tolerance: 0.0001);
  //     final simplifiedCoordinates = simplifyPolyline(polylineCoordinates, tolerance: 0.0005); // OR
  //
  //     _routeCache[cacheKey] = simplifiedCoordinates;
  //     return simplifiedCoordinates;
  //   } on TimeoutException catch (_) {
  //     debugPrint('Request timed out.');
  //     return [];
  //   } catch (e) {
  //     debugPrint('Route fetch error: $e');
  //     return [];
  //   }
  // }

  /// Computes the total distance of a route using an isolate
  static Future<double> computeRouteDistance(List<LatLng> points) async {
    if (points.isEmpty) return 0;
    return compute<List<LatLng>, double>(_calculateDistance, points);
  }

  /// Simplifies a polyline using the Douglas-Peucker algorithm
  static List<LatLng> simplifyPolyline(List<LatLng> points, {double tolerance = 0.0001}) {
    if (points.length <= 2) return points;

    List<LatLng> simplified = [];
    _simplifyDouglasPeucker(points, 0, points.length - 1, tolerance, simplified);
    return simplified;
  }

  /// Recursive Douglas-Peucker algorithm implementation
  static void _simplifyDouglasPeucker(List<LatLng> points, int start, int end, double tolerance, List<LatLng> result) {
    double maxDistance = 0;
    int index = 0;

    for (int i = start + 1; i < end; i++) {
      double distance = _perpendicularDistance(points[i], points[start], points[end]);
      if (distance > maxDistance) {
        maxDistance = distance;
        index = i;
      }
    }

    if (maxDistance > tolerance) {
      _simplifyDouglasPeucker(points, start, index, tolerance, result);
      result.add(points[index]);
      _simplifyDouglasPeucker(points, index, end, tolerance, result);
    } else {
      if (result.isEmpty) result.add(points[start]);
      if (start != end) result.add(points[end]);
    }
  }

  /// Calculates perpendicular distance from a point to a line segment
  static double _perpendicularDistance(LatLng point, LatLng start, LatLng end) {
    return Geolocator.distanceBetween(
      point.latitude,
      point.longitude,
      start.latitude,
      start.longitude,
    );
  }
}

/// Static function to decode polyline in isolate
List<LatLng> _decodePolyline(String encodedPolyline) {
  final points = PolylinePoints().decodePolyline(encodedPolyline);
  return points.map((p) => LatLng(p.latitude, p.longitude)).toList();
}

/// Static function to calculate distance in isolate
double _calculateDistance(List<LatLng> points) {
  double totalDistance = 0;
  for (int i = 0; i < points.length - 1; i++) {
    totalDistance += Geolocator.distanceBetween(
      points[i].latitude,
      points[i].longitude,
      points[i + 1].latitude,
      points[i + 1].longitude,
    );
  }
  return totalDistance;
}