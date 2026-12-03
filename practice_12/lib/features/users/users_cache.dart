import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'user.dart';

/// Last good list on disk. Documents, not Temporary: the OS may empty
/// Temporary whenever it wants, and "temporary" is exactly what it says.
class UsersCache {
  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/users.json');
  }

  Future<void> save(List<User> list) async {
    final file = await _file();
    await file.writeAsString(jsonEncode([for (final u in list) u.toJson()]));
  }

  /// null = nothing saved yet (or the file is damaged).
  Future<List<User>?> load() async {
    final file = await _file();
    if (!await file.exists()) return null;
    try {
      final raw = jsonDecode(await file.readAsString()) as List<dynamic>;
      return [
        for (final e in raw) User.fromJson(e as Map<String, dynamic>),
      ];
    } on FormatException {
      return null;
    } on TypeError {
      return null; // written by an older version of the model
    }
  }
}
