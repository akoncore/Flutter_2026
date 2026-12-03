import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../exceptions.dart';
import '../storage/secure_store.dart';

/// The only place (with main.dart) that knows about package:http.
/// It adds the Authorization header by itself: the repository never sees
/// the token, the screen never sees the header.
class ApiClient {
  ApiClient(this._client, this._store);

  final http.Client _client;
  final SecureStore _store;

  static const _base = 'https://jsonplaceholder.typicode.com';

  Future<Map<String, String>> _headers() async => {
        'Accept': 'application/json',
        if (await _store.readToken() case final t?) 'Authorization': 'Bearer $t',
      };

  Future<List<dynamic>> getList(String path) async {
    final http.Response res;
    try {
      res = await _client
          .get(Uri.parse('$_base$path'), headers: await _headers())
          .timeout(const Duration(seconds: 10));
    } on SocketException {
      throw const NoConnectionException();
    } on http.ClientException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    }
    if (res.statusCode != 200) throw ServerException(res.statusCode);
    return jsonDecode(res.body) as List<dynamic>;
  }
}
