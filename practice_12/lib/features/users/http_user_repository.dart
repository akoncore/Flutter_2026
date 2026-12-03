import 'dart:developer';
import 'dart:io';

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'user_repository.dart';
import 'users_cache.dart';
import 'users_result.dart';

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, [this._cache]);

  final ApiClient _api;
  final UsersCache? _cache;

  /// Fresh data when the network works (and remember it), the last saved
  /// list when it does not, and the original error when there is nothing.
  @override
  Future<UsersResult> getAll() async {
    try {
      final raw = await _api.get('/users');
      final fresh = _parse(() => [
        for (final e in raw as List<dynamic>)
          User.fromJson(e as Map<String, dynamic>),
      ]);
      await _save(fresh);
      return (items: fresh, fromCache: false);
    } on NoConnectionException {
      final saved = await _cache?.load();
      if (saved == null) rethrow;
      return (items: saved, fromCache: true);
    }
  }

  @override
  Future<User> getById(int id) async {
    final raw = await _api.get('/users/$id');
    return _parse(() => User.fromJson(raw as Map<String, dynamic>));
  }

  @override
  Future<User> create(User draft) async {
    final raw = await _api.post('/users', draft.toJson());
    return _parse(() => User.fromJson(raw as Map<String, dynamic>));
  }

  /// The server broke the contract: report it as an ApiException, not a crash.
  T _parse<T>(T Function() read) {
    try {
      return read();
    } on TypeError catch (e) {
      throw BadResponseException('users: $e');
    } on FormatException catch (e) {
      throw BadResponseException('users: ${e.message}');
    }
  }

  /// A full disk must not hide a list that has just arrived.
  Future<void> _save(List<User> users) async {
    try {
      await _cache?.save(users);
    } on FileSystemException catch (e) {
      log('users cache not saved: ${e.message}', name: 'users');
    }
  }
}
