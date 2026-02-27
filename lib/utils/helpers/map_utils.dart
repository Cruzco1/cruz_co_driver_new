import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:dropper/utils/services/directions_service.dart';

class MapUtils {
  /// Check and request location permissions
  static Future<bool> checkAndRequestLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are disabled
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// Get current user position
  static Future<Position?> getCurrentPosition() async {
    try {
      if (!await checkAndRequestLocationPermission()) {
        return null;
      }
      
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high
      );
    } catch (e) {
      debugPrint('Error getting current position: $e');
      return null;
    }
  }

  /// Get address from coordinates
  static Future<String> getAddressFromLatLng(double lat, double lng) async {
    try {
      List<geo.Placemark> placemarks = await geo.placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        geo.Placemark place = placemarks[0];
        return '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';
      }
      return 'Unknown location';
    } catch (e) {
      debugPrint('Error getting address: $e');
      return 'Unknown location';
    }
  }

  /// Calculate distance between two points in kilometers
  static double calculateDistance(LatLng point1, LatLng point2) {
    return Geolocator.distanceBetween(
      point1.latitude, 
      point1.longitude, 
      point2.latitude, 
      point2.longitude
    ) / 1000;
  }

  /// Create a custom marker with an SVG asset
  static Future<BitmapDescriptor> customMarkerFromAsset(String assetName, {double scale = 1.0}) async {
    final ByteData byteData = await rootBundle.load(assetName);
    final Uint8List byteList = byteData.buffer.asUint8List();

    final ui.Codec codec = await ui.instantiateImageCodec(
      byteList,
      targetWidth: (96 * scale).round(),
      targetHeight: (96 * scale).round()
    );

    final ui.FrameInfo fi = await codec.getNextFrame();
    final ByteData? data = await fi.image.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.bytes(data!.buffer.asUint8List());
  }

  /// Generate polyline between two points
  static Polyline generatePolyline({
    required String polylineId,
    required List<LatLng> points,
    Color color = Colors.blue,
    int width = 5,
    bool geodesic = true,
  }) {
    return Polyline(
      polylineId: PolylineId(polylineId),
      points: points,
      color: color,
      width: width,
      geodesic: geodesic,
    );
  }
  /// Load map style based on theme mode
  static Future<String?> loadMapStyle(bool isDarkMode) async {
    try {
      return await rootBundle.loadString(
        isDarkMode 
          ? 'assets/map_styles/uber.json'
          : 'assets/map_styles/uber.json'
      );
    } catch (e) {
      debugPrint('Error loading map style: $e');
      return null;
    }
  }
  
  /// Calculate bounds that include all the given coordinates
  static LatLngBounds getBoundsForCoordinates(List<LatLng> coordinates) {
    if (coordinates.isEmpty) {
      // Default bounds if no coordinates
      return  LatLngBounds(
        southwest: LatLng(0, 0),
        northeast: LatLng(0, 0),
      );
    }
    
    double minLat = coordinates[0].latitude;
    double maxLat = coordinates[0].latitude;
    double minLng = coordinates[0].longitude;
    double maxLng = coordinates[0].longitude;
    
    for (LatLng coordinate in coordinates) {
      if (coordinate.latitude < minLat) minLat = coordinate.latitude;
      if (coordinate.latitude > maxLat) maxLat = coordinate.latitude;
      if (coordinate.longitude < minLng) minLng = coordinate.longitude;
      if (coordinate.longitude > maxLng) maxLng = coordinate.longitude;
    }
    
    // Add padding to the bounds (about 10% of the span)
    double latPadding = (maxLat - minLat) * 0.1;
    double lngPadding = (maxLng - minLng) * 0.1;
    
    return LatLngBounds(
      southwest: LatLng(minLat - latPadding, minLng - lngPadding),
      northeast: LatLng(maxLat + latPadding, maxLng + lngPadding),
    );
  }
  /// Fetch route between two points using Google Directions API
  static Future<List<LatLng>> getRouteCoordinates(LatLng origin, LatLng destination) async {
    try {
      // Use the DirectionsService to get actual road route from Google Directions API
      List<LatLng> routePoints = await DirectionsService.getRouteCoordinatesFromDirectionsApi(origin, destination);
      
      // If we got coordinates from the API, use them
      if (routePoints.isNotEmpty) {
        return routePoints;
      }
      
      // Fallback to simulated route if the API call fails
      debugPrint('Falling back to simulated route due to API error or empty response');
      
      // Generate waypoints to simulate a realistic route
      List<LatLng> waypoints = [];
      
      // Create a more realistic route with multiple segments
      // This simulates a route that follows streets instead of a straight line
      
      // Step 1: Calculate the straight-line distance and bearing
      double distance = calculateDistance(origin, destination);
      double bearing = _calculateBearing(origin, destination);
      
      // Step 2: Determine the complexity of the route based on distance
      int numPoints = (distance * 10).round().clamp(10, 30); // More points for longer distances
      int numSegments = (distance * 2).round().clamp(2, 5); // More segments for longer distances
      
      // Step 3: Create waypoints along multiple route segments
      LatLng currentPoint = origin;
      
      for (int segment = 0; segment < numSegments; segment++) {
        // For each segment, determine a new sub-destination with a deviation
        // This simulates roads that don't go in a straight line
        
        // Calculate how far we've gone and how far we still need to go
        double segmentProgress = segment / numSegments;
        
        // Create a segment point that deviates from the straight line
        double segmentBearing = bearing;
        
        // Add a deviation to the bearing, decreasing as we get closer to the destination
        // This makes the route take a few turns but eventually head to the destination
        if (segment < numSegments - 1) {
          // Add a 20-45 degree deviation for middle segments
          double deviation = (segment.isEven ? 1 : -1) * (20 + 25 * (1 - segmentProgress));
          segmentBearing += deviation;
        }
        
        // Calculate the segment length as a fraction of the total distance
        double segmentLength = distance / numSegments;
        
        // Create the endpoint of this segment
        LatLng segmentEnd = _destinationPoint(
          currentPoint, 
          segmentBearing, 
          segmentLength
        );
        
        // If it's the last segment, use the actual destination
        if (segment == numSegments - 1) {
          segmentEnd = destination;
        }
        
        // Create points along this segment
        int pointsInSegment = (numPoints / numSegments).round();
        
        for (int i = 1; i <= pointsInSegment; i++) {
          // Create a point along this segment
          double fraction = i / (pointsInSegment + 1);
          
          // Interpolate between currentPoint and segmentEnd
          double lat = currentPoint.latitude + (segmentEnd.latitude - currentPoint.latitude) * fraction;
          double lng = currentPoint.longitude + (segmentEnd.longitude - currentPoint.longitude) * fraction;
          
          // Add a small random deviation to simulate a curve rather than a straight line
          double smallDeviation = (i.isEven ? 1 : -1) * 0.0005 * sin(fraction * 3.14);
          
          waypoints.add(LatLng(
            lat + smallDeviation,
            lng + smallDeviation,
          ));
        }
        
        // Move to the next segment
        if (segment < numSegments - 1) {
          waypoints.add(segmentEnd);
          currentPoint = segmentEnd;
        }
      }
      
      // Combine origin, waypoints, and destination
      List<LatLng> route = [origin, ...waypoints, destination];
      
      return route;
    } catch (e) {
      debugPrint('Error getting route: $e');
      // If there's an error, return just the origin and destination
      return [origin, destination];
    }
  }
  
  /// Calculate the initial bearing from point 1 to point 2
  static double _calculateBearing(LatLng point1, LatLng point2) {
    double lat1 = _degreesToRadians(point1.latitude);
    double lng1 = _degreesToRadians(point1.longitude);
    double lat2 = _degreesToRadians(point2.latitude);
    double lng2 = _degreesToRadians(point2.longitude);
    
    double y = sin(lng2 - lng1) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(lng2 - lng1);
    double bearing = atan2(y, x);
    
    // Convert to degrees
    bearing = _radiansToDegrees(bearing);
    
    // Normalize to 0-360
    return (bearing + 360) % 360;
  }
  
  /// Calculate the destination point given a starting point, bearing and distance
  static LatLng _destinationPoint(LatLng start, double bearing, double distance) {
    // Earth's radius in km
    const double R = 6371.0;
    
    // Convert distance from km to radians
    double distRad = distance / R;
    
    // Convert bearing to radians
    double bearingRad = _degreesToRadians(bearing);
    
    // Convert starting point to radians
    double lat1 = _degreesToRadians(start.latitude);
    double lng1 = _degreesToRadians(start.longitude);
    
    // Calculate destination latitude
    double lat2 = asin(sin(lat1) * cos(distRad) + cos(lat1) * sin(distRad) * cos(bearingRad));
    
    // Calculate destination longitude
    double lng2 = lng1 + atan2(
      sin(bearingRad) * sin(distRad) * cos(lat1),
      cos(distRad) - sin(lat1) * sin(lat2)
    );
    
    // Convert back to degrees
    return LatLng(_radiansToDegrees(lat2), _radiansToDegrees(lng2));
  }
  
  /// Convert degrees to radians
  static double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }
  
  /// Convert radians to degrees
  static double _radiansToDegrees(double radians) {
    return radians * 180 / pi;
  }
}
