import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../storage/secure_store.dart';
import 'api_exception.dart';

/// Owns the wire. It adds the Authorization header by itself: the repository
/// never sees the token, the screen never sees the header.
class ApiClient {
  ApiClient(this._client, {required this.host, SecureStore? store})
    : _store = store;

  final http.Client _client;
  final String host;
  final SecureStore? _store;

  Future<Object?> get(String path) async {
    final headers = await _headers();
    final res = await _send(
      () => _client.get(Uri.https(host, path), headers: headers),
    );
    _check(res.statusCode, 200);
    return _decode(res.body);
  }

  Future<Object?> post(String path, Map<String, dynamic> body) async {
    final headers = {
      ...await _headers(),
      'Content-Type': 'application/json; charset=utf-8',
    };
    final res = await _send(
      () => _client.post(
        Uri.https(host, path),
        headers: headers,
        body: jsonEncode(body),
      ),
    );
    _check(res.statusCode, 201);
    return _decode(res.body);
  }

  Future<Map<String, String>> _headers() async {
    final token = await _store?.readToken();
    return {
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<http.Response> _send(Future<http.Response> Function() request) async {
    try {
      final res = await request().timeout(const Duration(seconds: 10));
      log('${res.request?.method} ${res.statusCode}', name: 'api');
      return res;
    } on SocketException {
      throw const NoConnectionException();
    } on http.ClientException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    }
  }

  void _check(int status, int expected) {
    if (status == expected) return;
    if (status == 401) throw const UnauthorizedException();
    if (status == 404) throw const NotFoundException();
    throw ServerException(status);
  }

  Object? _decode(String body) {
    try {
      return jsonDecode(body);
    } on FormatException {
      throw const BadResponseException('body is not JSON');
    }
  }
}
