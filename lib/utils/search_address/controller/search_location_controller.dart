import 'package:dropper/Utils/app_imports/app_imports.dart';
import 'package:dropper/utils/constants/app_constants.dart';
import 'package:dropper/utils/search_address/model/location_result_model.dart';
import 'package:dropper/utils/search_address/view/widget/search_tile.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class SearchLocationController extends GetxController {
  var isLoading = false.obs;
  var showSearch = false.obs;
  var checkController = true.obs;
  var lat = 0.0.obs;
  var lang = 0.0.obs;
  var isUserSelectedLocation = false.obs;
  var userSelectedLocation = 'Loading...'.obs;
  LocationResult? selectedLocationResult;
  var lastSelectedLocation = Rxn<LocationResult>();
  updateLoading(bool load) {
    isLoading.value = load;
    update();
  }

  GoogleMapController? mapController;

  final Rx<TextEditingController> addressController =
      TextEditingController().obs;

  static Future<List<Map<String, dynamic>>> getPlaceAutocomplete({
    required String input,
    required double lat,
    required double lng,
  }) async {
    final url =
        Uri.parse("https://places.googleapis.com/v1/places:autocomplete");

    final body = jsonEncode({
      "input": input,
      "locationBias": {
        "circle": {
          "center": {"latitude": lat, "longitude": lng},
          "radius": 50000.0 // 50 km radius
        }
      }
    });

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'X-Goog-Api-Key': AppConstants.googleApiKey,
          // UPDATED: Request mainText and secondaryText from structuredFormat
          'X-Goog-FieldMask':
              'suggestions.placePrediction.placeId,suggestions.placePrediction.text,suggestions.placePrediction.structuredFormat.mainText,suggestions.placePrediction.structuredFormat.secondaryText',
        },
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['suggestions'] != null && data['suggestions'] is List) {
          // Extract the 'placePrediction' object from each suggestion
          return (data['suggestions'] as List)
              .map((e) => e['placePrediction'] as Map<String, dynamic>)
              .toList();
        } else {
          debugPrint(
              '⚠️ No suggestions found in response or malformed response: $data');
          return [];
        }
      } else {
        final errorBody = response.body;
        debugPrint('❌ API Error: ${response.statusCode} - $errorBody');
        
        // Parse error response for better debugging
        try {
          final errorData = jsonDecode(errorBody);
          if (errorData['error'] != null) {
            final error = errorData['error'];
            final code = error['code'];
            final message = error['message'];
            final status = error['status'];
            
            debugPrint('🔴 Places API Error Details:');
            debugPrint('   Code: $code');
            debugPrint('   Status: $status');
            debugPrint('   Message: $message');
            
            // Check for specific 403 error about API not enabled
            if (code == 403 && status == 'PERMISSION_DENIED') {
              final platformName = GetPlatform.isIOS ? 'iOS' : GetPlatform.isAndroid ? 'Android' : 'Unknown';
              debugPrint('');
              debugPrint('⚠️⚠️⚠️ IMPORTANT: Places API (New) Configuration Issue ($platformName) ⚠️⚠️⚠️');
              debugPrint('The Places API (New) needs to be enabled in Google Cloud Console.');
              debugPrint('');
              debugPrint('Please follow these steps:');
              debugPrint('1. Go to: https://console.cloud.google.com/apis/library/places.googleapis.com');
              debugPrint('2. Select project: 258464830159');
              debugPrint('3. Click "Enable"');
              debugPrint('4. Wait a few minutes for changes to propagate');
              if (GetPlatform.isIOS) {
                debugPrint('5. Verify API key restrictions allow iOS bundle ID: com.example.klozaaDriver');
                debugPrint('   - Go to: https://console.cloud.google.com/apis/credentials');
                debugPrint('   - Select your API key: ${AppConstants.googleApiKey.substring(0, 20)}...');
                debugPrint('   - Under "Application restrictions", ensure iOS bundle ID is allowed');
                debugPrint('   - Bundle ID: com.example.klozaaDriver');
              } else if (GetPlatform.isAndroid) {
                debugPrint('5. Verify API key restrictions allow Android package name');
              }
              debugPrint('');
              
              // Check if there's an activation URL in the error
              if (error['details'] != null && error['details'] is List) {
                for (var detail in error['details']) {
                  if (detail['@type'] == 'type.googleapis.com/google.rpc.ErrorInfo') {
                    final activationUrl = detail['metadata']?['activationUrl'];
                    if (activationUrl != null) {
                      debugPrint('🔗 Direct activation link: $activationUrl');
                    }
                  }
                }
              }
            }
          }
        } catch (e) {
          debugPrint('Could not parse error response: $e');
        }
        
        return [];
      }
    } catch (e, st) {
      debugPrint('🧨 Exception in GooglePlacesService: $e\n$st');
      return [];
    }
  }

  void findPlaces({
    required String placeName,
    required double latitude,
    required double longitude,
  }) async {
    debugPrint('🔍 Finding places for: $placeName');

    if (placeName.isEmpty) return;

    try {
      final results = await getPlaceAutocomplete(
        input: placeName,
        lat: latitude,
        lng: longitude,
      );

      final predictions = results
          .map((json) => PlacePredictions.fromNewPlacesApi(json))
          .toList();

      updatePlacePredictions(predictions);
      debugPrint("✅ Fetched ${predictions.length} predictions");
    } catch (e, st) {
      debugPrint("❌ Failed to fetch predictions: $e\n$st");
      updatePlacePredictions([]);
    }
  }

  var placePredictionsList = <PlacePredictions>[].obs;

  updatePlacePredictions(var placesList) {
    placePredictionsList.value = placesList;
    update();
  }

  updateLocationTile(val) {
    showSearch.value = val;
    update();
  }

  updateStatus(var value) {
    checkController.value = value;
    update();
  }

  updateLatLong(double latitude, double longitude) {
    lat.value = latitude;
    lang.value = longitude;
    updateCameraPosition(latitude, longitude);
    update();
  }

  CameraPosition initialCamera = const CameraPosition(
    target: LatLng(48.8561, 2.2930),
    zoom: 18,
  );

  updateCameraPosition(double lat, double long) {
    initialCamera = CameraPosition(
      target: LatLng(lat, long),
      zoom: 18,
    );
  }

  updateAddressLocation(var address) {
    if (isUserSelectedLocation.isTrue) {
      addressController.value.text = address;
    }

    userSelectedLocation.value = address;
    update();
    debugPrint('Address update $userSelectedLocation');
  }

  var isUpdateFromMap = false.obs;
  updateFromMap(bool val) {
    isUpdateFromMap.value = val;
    update();
  }
  // For debugPrint

  Future<bool> getLatLongWithPlaceId(String placeId) async {
    try {
      final url =
          'https://places.googleapis.com/v1/places/$placeId?fields=location&key=${AppConstants.googleApiKey}&languageCode=en';

      debugPrint("getLatLongWithPlaceId: Calling API - $url");

      final response = await http.get(Uri.parse(url));
      debugPrint(
          "getLatLongWithPlaceId: Response status - ${response.statusCode}, Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        debugPrint("getLatLongWithPlaceId: JSON response - $jsonResponse");

        if (jsonResponse is Map<String, dynamic>) {
          final location = jsonResponse['location'] as Map<String, dynamic>?;
          if (location != null) {
            final latitude = location['latitude'] as double?;
            final longitude = location['longitude'] as double?;
            if (latitude != null && longitude != null) {
              lat.value = latitude;
              lang.value = longitude;
              debugPrint(
                  "getLatLongWithPlaceId: Success - Lat: $latitude, Lng: $longitude");
              return true;
            } else {
              debugPrint("getLatLongWithPlaceId: Missing lat/lng in response");
              return false;
            }
          } else {
            debugPrint("getLatLongWithPlaceId: Missing location in response");
            return false;
          }
        } else {
          debugPrint(
              "getLatLongWithPlaceId: Invalid JSON response type - $jsonResponse");
          return false;
        }
      } else {
        debugPrint(
            "getLatLongWithPlaceId: HTTP error - Status: ${response.statusCode}, Body: ${response.body}");
        
        // Parse error response for better debugging
        try {
          final errorBody = response.body;
          final errorData = jsonDecode(errorBody);
          if (errorData['error'] != null) {
            final error = errorData['error'];
            final code = error['code'];
            final status = error['status'];
            
            if (code == 403 && status == 'PERMISSION_DENIED') {
              debugPrint('⚠️ getLatLongWithPlaceId: Places API (New) not enabled or restricted');
              debugPrint('   This is the same issue as autocomplete - enable Places API (New) in Google Cloud Console');
            }
          }
        } catch (e) {
          // Ignore parsing errors
        }
        
        return false;
      }
    } catch (e, stackTrace) {
      debugPrint(
          "getLatLongWithPlaceId: Exception - $e\nStackTrace: $stackTrace");
      return false;
    }
  }

  Future<LocationResult?> getAddressFromLatLng(
      double latitude, double longitude) async {
    try {
      final url =
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=$latitude,$longitude&key=${AppConstants.googleApiKey}&language=en';
      debugPrint("getAddressFromLatLng: Calling API - $url");

      final response = await http.get(Uri.parse(url));
      // debugPrint(
      //     "getAddressFromLatLng: Response status - ${response.statusCode}, Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        debugPrint("getAddressFromLatLng: JSON response - $jsonResponse");

        if (jsonResponse is Map<String, dynamic>) {
          final status = jsonResponse['status'] as String?;
          if (status == 'OK') {
            final results = jsonResponse['results'] as List<dynamic>?;
            if (results != null && results.isNotEmpty) {
              final result = results[0] as Map<String, dynamic>;
              final addressComponents =
                  result['address_components'] as List<dynamic>?;
              final fullAddress = result['formatted_address'] as String?;

              String? city, country, zipCode;
              if (addressComponents != null) {
                for (var component in addressComponents) {
                  final types = component['types'] as List<dynamic>?;
                  if (types != null) {
                    if (types.contains('locality')) {
                      city = component['long_name'] as String?;
                    } else if (types.contains('country')) {
                      country = component['long_name'] as String?;
                    } else if (types.contains('postal_code')) {
                      zipCode = component['long_name'] as String?;
                    }
                  }
                }
              }

              debugPrint(
                  "getAddressFromLatLng: Parsed - fullAddress: $fullAddress, city: $city, country: $country, zipCode: $zipCode");
              return LocationResult(
                latitude: latitude,
                longitude: longitude,
                fullAddress: fullAddress ?? '',
                city: city ?? '',
                country: country ?? '',
                zipCode: zipCode ?? '',
              );
            } else {
              debugPrint(
                  "getAddressFromLatLng: No results found for coordinates ($latitude, $longitude)");
              return null;
            }
          } else {
            debugPrint(
                "getAddressFromLatLng: API error - Status: $status, Error: ${jsonResponse['error_message']}");
            return null;
          }
        } else {
          debugPrint(
              "getAddressFromLatLng: Invalid JSON response type - $jsonResponse");
          return null;
        }
      } else {
        debugPrint(
            "getAddressFromLatLng: HTTP error - Status: ${response.statusCode}");
        return null;
      }
    } catch (e, stackTrace) {
      debugPrint(
          "getAddressFromLatLng: Exception - $e\nStackTrace: $stackTrace");
      return null;
    }
  }

  void updateLastSelectedLocation(LocationResult location) {
    lastSelectedLocation.value = location;
    update();
  }
}
