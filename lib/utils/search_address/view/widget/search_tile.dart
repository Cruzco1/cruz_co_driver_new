import 'dart:io';

import '../../../app_imports/app_imports.dart';
import 'package:http/http.dart' as http;

// --- PlacePredictions Model ---
class PlacePredictions {
  final String placeId;
  final String text; // The full display text
  final String? mainText; // e.g., "Eiffel Tower"
  final String? secondaryText; // e.g., "Champ de Mars, Paris, France"

  PlacePredictions({
    required this.placeId,
    required this.text,
    this.mainText,
    this.secondaryText,
  });

  // Factory constructor to parse data from the New Places API Autocomplete response
  factory PlacePredictions.fromNewPlacesApi(Map<String, dynamic> json) {
    final structuredFormat = json['structuredFormat'] as Map<String, dynamic>?;
    final textMap = json['text'] as Map<String, dynamic>?;

    return PlacePredictions(
      placeId: json['placeId'] as String,
      text: textMap?['text'] as String? ??
          '', // fallback to empty string or handle gracefully
      mainText: structuredFormat?['mainText']?['text'] as String?,
      secondaryText: structuredFormat?['secondaryText']?['text'] as String?,
    );
  }

  @override
  String toString() {
    return 'PlacePredictions(placeId: $placeId, text: $text, mainText: $mainText, secondaryText: $secondaryText)';
  }
}

class PredTile extends StatelessWidget {
  final PlacePredictions placePredictions;
  final VoidCallback ontap;

  const PredTile({
    Key? key,
    required this.placePredictions,
    required this.ontap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: ontap,
      title: AppText(
        text: placePredictions.mainText ??
            placePredictions.text, // Use mainText, fallback to full text
        style: TextStyle(fontWeight: FontWeights.semiBold),
      ),
      subtitle: placePredictions.secondaryText != null &&
              placePredictions.secondaryText!.isNotEmpty
          ? AppText(
              text: placePredictions
                  .secondaryText!, // Show city, state, country here
              style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: AppDimensions.FONT_SIZE_12),
            )
          : null, // Don't show subtitle if empty
      leading: Icon(
        Icons.location_on_outlined,
        color: AppColors.PRIMARY_COLOR,
      ),
    );
  }
}

class RequestAssistant {
  static Future<dynamic> getRequest(String url) async {
    debugPrint('🌐 Sending GET request: $url');

    try {
      final response =
          await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        debugPrint("✅ Response JSON: ${response.body}");
        return jsonData;
      } else {
        debugPrint(
            "❌ HTTP error: ${response.statusCode} - ${response.reasonPhrase}");
        return 'failed';
      }
    } on SocketException catch (e) {
      debugPrint('🚫 Network error: $e');
      return 'failed';
    } on TimeoutException catch (e) {
      debugPrint('⏱️ Request timed out: $e');
      return 'failed';
    } on FormatException catch (e) {
      debugPrint('🧨 JSON format error: $e');
      return 'failed';
    } catch (e, st) {
      debugPrint('❗ Unexpected error: $e\n$st');
      return 'failed';
    }
  }
}
