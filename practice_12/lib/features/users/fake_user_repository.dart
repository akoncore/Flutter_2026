import '../../core/api/api_exception.dart';
import 'address.dart';
import 'geo.dart';
import 'user.dart';
import 'user_repository.dart';
import 'users_result.dart';

/// Two users built in Dart; used by the tests and by the demo mode.
class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  bool fail;
  Duration delay;

  static const _users = [
    User(
      id: 1,
      name: 'Aigerim Test',
      email: 'aigerim@example.com',
      phone: '+7 700 000 0001',
      website: 'example.com',
      address: Address(city: 'Almaty', geo: Geo(lat: 43.24, lng: 76.89)),
    ),
    User(
      id: 2,
      name: 'Daniyar Test',
      email: 'daniyar@example.com',
      phone: '+7 700 000 0002',
      website: 'example.org',
      address: Address(city: 'Astana', geo: Geo(lat: 51.13, lng: 71.43)),
    ),
  ];

  @override
  Future<UsersResult> getAll() async {
    await _simulate();
    return (items: _users, fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    await _simulate();
    return _users.firstWhere(
      (u) => u.id == id,
      orElse: () => throw const NotFoundException(),
    );
  }

  @override
  Future<User> create(User draft) async {
    await _simulate();
    return draft;
  }

  Future<void> _simulate() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (fail) throw const NoConnectionException();
  }
}
