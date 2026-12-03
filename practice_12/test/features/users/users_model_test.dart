import 'package:flutter_test/flutter_test.dart';
import 'package:users_app/core/api/api_exception.dart';
import 'package:users_app/features/users/users_model.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  test('load puts the repository items into the model', () async {
    final model = UsersModel(FakeUserRepository());

    await model.load();

    expect(model.items, hasLength(2));
    expect(model.loading, isFalse);
    expect(model.error, isNull);
  });

  test('load with no connection sets error', () async {
    final model = UsersModel(FakeUserRepository(fail: true));

    await model.load();

    expect(model.error, isA<NoConnectionException>());
    expect(model.loading, isFalse);
  });
}
