class LocationResult {
  final String? fullAddress;
  final String? country;
  final String? city;
  final String? zipCode;
  final double? latitude;
  final double? longitude;

  LocationResult({
    this.fullAddress,
    this.country,
    this.city,
    this.zipCode,
    this.latitude,
    this.longitude,
  });

  @override
  String toString() {
    return '''
    Address: ${fullAddress ?? ''}
    Country: ${country ?? ''}
    City: ${city ?? ''}
    Zip: ${zipCode ?? ''}
    Lat: ${latitude ?? 0.0}
    Lng: ${longitude ?? 0.0}
    ''';
  }
}
