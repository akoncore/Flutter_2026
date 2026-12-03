import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:users_app/features/users/geo.dart';
import 'package:users_app/features/users/user.dart';

import 'user_json.dart';

void main() {
  Map<String, dynamic> json() => jsonDecode(userJson) as Map<String, dynamic>;

  test('fromJson reads name, city and latitude', () {
    final user = User.fromJson(json());

    expect(user.name, 'Leanne Graham');
    expect(user.address.city, 'Gwenborough');
    expect(user.address.geo.lat, -37.3159);
  });

  test('fromJson rejects an id sent as a string', () {
    final broken = json()..['id'] = '1';

    expect(() => User.fromJson(broken), throwsA(isA<TypeError>()));
  });

  test('Geo.fromJson rejects a numeric lat', () {
    final broken = <String, dynamic>{'lat': -37.3159, 'lng': '81.1496'};

    expect(() => Geo.fromJson(broken), throwsA(isA<TypeError>()));
  });
}
