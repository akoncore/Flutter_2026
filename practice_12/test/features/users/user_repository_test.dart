import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:users_app/core/api/api_client.dart';
import 'package:users_app/core/api/api_exception.dart';
import 'package:users_app/features/users/http_user_repository.dart';

import 'user_json.dart';

HttpUserRepository repoWith(MockClientHandler handler) =>
    HttpUserRepository(ApiClient(MockClient(handler), host: 'example.test'));

void main() {
  test('404 becomes NotFoundException', () {
    final repo = repoWith((_) async => http.Response('{"error":"gone"}', 404));

    expect(repo.getById(99), throwsA(isA<NotFoundException>()));
  });

  test('500 becomes ServerException', () {
    final repo = repoWith((_) async => http.Response('', 500));

    expect(repo.getById(1), throwsA(isA<ServerException>()));
  });

  test('SocketException becomes NoConnectionException', () {
    final repo = repoWith((_) async => throw const SocketException('down'));

    expect(repo.getById(1), throwsA(isA<NoConnectionException>()));
  });

  test('a numeric lat becomes BadResponseException', () {
    final json = jsonDecode(userJson) as Map<String, dynamic>;
    json['address']['geo']['lat'] = -37.3159;
    final repo = repoWith((_) async => http.Response(jsonEncode(json), 200));

    expect(repo.getById(1), throwsA(isA<BadResponseException>()));
  });
}
