class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.city,
  });

  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String city;

  /// jsonplaceholder shape (city is nested in address).
  factory User.fromApi(Map<String, dynamic> j) => User(
        id: j['id'] as int,
        name: j['name'] as String? ?? '',
        email: j['email'] as String? ?? '',
        phone: j['phone'] as String? ?? '',
        website: j['website'] as String? ?? '',
        city: (j['address'] as Map<String, dynamic>?)?['city'] as String? ?? '',
      );

  /// Our own flat shape, written by [toJson] and read back from the cache.
  factory User.fromJson(Map<String, dynamic> j) => User(
        id: j['id'] as int,
        name: j['name'] as String? ?? '',
        email: j['email'] as String? ?? '',
        phone: j['phone'] as String? ?? '',
        website: j['website'] as String? ?? '',
        city: j['city'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'website': website,
        'city': city,
      };

  /// Digits (and a leading +) only: '1-770-736-8031 x56442' -> '17707368031'
  /// The extension is cut at 'x'.
  String get phoneDigits {
    final main = phone.split('x').first;
    return main.replaceAll(RegExp(r'[^0-9+]'), '');
  }

  String get initial => name.isEmpty ? '?' : name[0].toUpperCase();
}
