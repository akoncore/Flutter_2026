import 'address.dart';

class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
  });

  /// The jsonplaceholder shape; the cache stores the same shape.
  factory User.fromJson(Map<String, dynamic> j) => User(
    id: j['id'] as int,
    name: j['name'] as String,
    email: j['email'] as String,
    phone: j['phone'] as String? ?? '',
    website: j['website'] as String? ?? '',
    address: Address.fromJson(j['address'] as Map<String, dynamic>),
  );

  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final Address address;

  String get city => address.city;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'website': website,
    'address': address.toJson(),
  };

  /// Digits (and a leading +) only; the extension is cut at 'x'.
  String get phoneDigits =>
      phone.split('x').first.replaceAll(RegExp(r'[^0-9+]'), '');

  String get initial => name.isEmpty ? '?' : name[0].toUpperCase();
}
