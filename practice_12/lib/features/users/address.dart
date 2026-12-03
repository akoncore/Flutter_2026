import 'geo.dart';

class Address {
  const Address({required this.city, required this.geo});

  factory Address.fromJson(Map<String, dynamic> j) => Address(
    city: j['city'] as String,
    geo: Geo.fromJson(j['geo'] as Map<String, dynamic>),
  );

  final String city;
  final Geo geo;

  Map<String, dynamic> toJson() => {'city': city, 'geo': geo.toJson()};
}
