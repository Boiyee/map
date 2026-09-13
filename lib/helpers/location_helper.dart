import 'dart:convert';

import 'package:http/http.dart' as http;

const googleApiKey = 'AIzaSyA1g0k7r6J8x5y9z2a3b4c5'; // incorrect api key

class LocationHelper {
  static String generateLocationPreviewImage({
    required double latitude,
    required double longitude,
  }) {
    return 'https://maps.googleapis.com/maps/api/staticmap?center=$latitude,$longitude&zoom=16&size=600x300&maptype=roadmap&markers=color:red%7Clabel:A%7C$latitude,$longitude&key=$googleApiKey';
  }

  static Future<String> getPlaceAddress(double lat, double lng) async {
    final url = Uri.parse(
      'https://geocode.googleapis.com/v4/geocode/location/$lat,$lng?key=$googleApiKey',
    );
    final response = await http.get(url);
    return json.decode(response.body)['results'][0]['formatted_address'];
  }
}
