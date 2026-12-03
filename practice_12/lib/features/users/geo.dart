class Geo {
  const Geo({required this.lat, required this.lng});

  /// The API sends coordinates as strings.
  factory Geo.fromJson(Map<String, dynamic> j) => Geo(
    lat: double.parse(j['lat'] as String),
    lng: double.parse(j['lng'] as String),
  );

  final double lat;
  final double lng;

  Map<String, dynamic> toJson() => {'lat': '$lat', 'lng': '$lng'};
}
